from flask import Flask, render_template, request, redirect, url_for, session, flash
import mysql.connector
from mysql.connector import Error, IntegrityError
from werkzeug.security import generate_password_hash, check_password_hash
from datetime import datetime, timezone

app = Flask(__name__)
app.secret_key = 'your_secret_key'

@app.context_processor
def inject_now():
    return {'now': datetime.now(timezone.utc)}

try:
    db_root = mysql.connector.connect(
        host="localhost",
        user="root",
        password=""
    )
    cursor_root = db_root.cursor()
    cursor_root.execute("CREATE DATABASE IF NOT EXISTS finance")
    db_root.commit()
    cursor_root.close()
    db_root.close()
except Error as e:
    print(f"Error while creating database: {e}")

db = mysql.connector.connect(
    host="localhost",
    user="root",
    password="",
    database="finance"
)
cursor = db.cursor(dictionary=True)

cursor.execute("""
CREATE TABLE IF NOT EXISTS user (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(80) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL
)
""")

cursor.execute("""
CREATE TABLE IF NOT EXISTS transaction (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    amount FLOAT NOT NULL,
    type VARCHAR(10) NOT NULL,
    category VARCHAR(100),
    description VARCHAR(200),
    date DATE,
    FOREIGN KEY (user_id) REFERENCES user(id) ON DELETE CASCADE
)
""")

cursor.execute("""
CREATE TABLE IF NOT EXISTS category (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    name VARCHAR(100) NOT NULL,
    type VARCHAR(10) NOT NULL,
    UNIQUE(user_id, name),
    FOREIGN KEY (user_id) REFERENCES user(id) ON DELETE CASCADE
)
""")

db.commit()


@app.route('/')
def home():
    return render_template('home.html')


@app.route('/dashboard')
def index():
    if 'user_id' not in session:
        return redirect(url_for('home'))

    user_id = session['user_id']
    search = request.args.get('search', '').strip()
    category = request.args.get('category', '').strip()

    query = "SELECT * FROM transaction WHERE user_id = %s"
    params = [user_id]

    if search:
        query += " AND description LIKE %s"
        params.append(f"%{search}%")
    if category:
        query += " AND category = %s"
        params.append(category)

    query += " ORDER BY id DESC LIMIT 10"
    cursor.execute(query, params)
    transactions = cursor.fetchall()

    cursor.execute("SELECT SUM(amount) as income FROM transaction WHERE user_id=%s AND type='income'", (user_id,))
    income = cursor.fetchone()['income'] or 0

    cursor.execute("SELECT SUM(amount) as expense FROM transaction WHERE user_id=%s AND type='expense'", (user_id,))
    expense = cursor.fetchone()['expense'] or 0

    balance = income - expense

    cursor.execute("""
        SELECT category, SUM(amount) as total
        FROM transaction
        WHERE user_id=%s AND type='expense'
        GROUP BY category
    """, (user_id,))
    categories = cursor.fetchall()
    category_labels = [c['category'] for c in categories]
    category_amounts = [c['total'] for c in categories]

    cursor.execute("SELECT DISTINCT category FROM transaction WHERE user_id=%s", (user_id,))
    all_categories = [c['category'] for c in cursor.fetchall() if c['category']]

    return render_template('dashboard.html',
                           transactions=transactions,
                           income=income,
                           expense=expense,
                           balance=balance,
                           all_categories=all_categories,
                           category_labels=category_labels,
                           category_amounts=category_amounts
                           )


@app.route('/login', methods=['GET', 'POST'])
def login():
    if request.method == 'POST':
        uname = request.form['username']
        pwd = request.form['password']

        cursor.execute("SELECT * FROM user WHERE username=%s", (uname,))
        user = cursor.fetchone()

        if user and check_password_hash(user['password'], pwd):
            session['user_id'] = user['id']
            flash(f"Welcome back, {user['username']}!")
            return redirect(url_for('index'))

        flash("Invalid credentials")
    return render_template('login.html')


@app.route('/register', methods=['GET', 'POST'])
def register():
    if request.method == 'POST':
        uname = request.form['username']
        pwd = request.form['password']

        cursor.execute("SELECT * FROM user WHERE username=%s", (uname,))
        if cursor.fetchone():
            flash("Username already exists.")
            return redirect(url_for('register'))

        hashed_pw = generate_password_hash(pwd)
        cursor.execute("INSERT INTO user (username, password) VALUES (%s, %s)", (uname, hashed_pw))
        db.commit()

        cursor.execute("SELECT id FROM user WHERE username=%s", (uname,))
        user_id = cursor.fetchone()['id']
        session['user_id'] = user_id

        default_categories = [
            ("Food", "expense"),
            ("Transport", "expense"),
            ("Rent", "expense"),
            ("Shopping", "expense"),
            ("Entertainment", "expense"),
            ("Health", "expense"),
            ("Utilities", "expense"),
            ("Others", "expense"),
            ("Salary", "income"),
            ("Business", "income"),
            ("Investment", "income"),
        ]
        for cat, ctype in default_categories:
            try:
                cursor.execute("INSERT INTO category (user_id, name, type) VALUES (%s, %s, %s)", (user_id, cat, ctype))
            except:
                pass
        db.commit()

        flash("Registration successful with default categories!")
        return redirect(url_for('index'))

    return render_template('register.html')


@app.route('/add', methods=['GET', 'POST'])
def add():
    if 'user_id' not in session:
        return redirect(url_for('login'))

    cursor.execute("SELECT * FROM category WHERE user_id=%s", (session['user_id'],))
    categories = cursor.fetchall()

    if request.method == 'POST':
        amount = float(request.form['amount'])
        type_ = request.form['type']
        category = request.form['category']
        description = request.form['description']
        date = request.form['date']

        cursor.execute("""
            INSERT INTO transaction (user_id, amount, type, category, description, date)
            VALUES (%s, %s, %s, %s, %s, %s)
        """, (session['user_id'], amount, type_, category, description, date))
        db.commit()
        flash("Transaction added successfully!")
        return redirect(url_for('index'))

    return render_template('add.html', categories=categories)


@app.route('/transactions', methods=["GET", "POST"])
def view_transactions():
    if 'user_id' not in session:
        return redirect(url_for('login'))

    category_filter = request.args.get("category", "")
    type_filter = request.args.get("type", "")
    start_date = request.args.get("start_date", "")
    end_date = request.args.get("end_date", "")

    query = "SELECT * FROM transaction WHERE user_id=%s"
    params = [session['user_id']]

    if category_filter:
        query += " AND category=%s"
        params.append(category_filter)

    if type_filter:
        query += " AND type=%s"
        params.append(type_filter)

    if start_date and end_date:
        query += " AND date BETWEEN %s AND %s"
        params.extend([start_date, end_date])

    query += " ORDER BY date DESC"

    cursor.execute(query, tuple(params))
    transactions = cursor.fetchall()

    cursor.execute("SELECT * FROM category WHERE user_id=%s", (session['user_id'],))
    categories = cursor.fetchall()

    return render_template(
        'view_transactions.html',
        transactions=transactions,
        categories=categories,
        category_filter=category_filter,
        type_filter=type_filter,
        start_date=start_date,
        end_date=end_date
    )


@app.route("/transactions/edit/<int:id>", methods=["POST"])
def edit_transaction(id):
    date = request.form.get("date")
    type_ = request.form.get("type")
    amount = float(request.form.get("amount", 0))
    category = request.form.get("category", "")
    description = request.form.get("description", "")

    cursor.execute("""
        UPDATE transaction
        SET date=%s, type=%s, amount=%s, category=%s, description=%s
        WHERE id=%s
    """, (date, type_, amount, category, description, id))
    db.commit()
    flash("Transaction updated successfully!", "success")
    return redirect(url_for("view_transactions"))


@app.route("/transactions/delete/<int:id>")
def delete_transaction(id):
    cursor.execute("DELETE FROM transaction WHERE id=%s", (id,))
    db.commit()
    flash("Transaction deleted successfully!", "danger")
    return redirect(url_for("view_transactions"))


@app.route('/categories', methods=['GET', 'POST'])
def categories():
    if 'user_id' not in session:
        return redirect(url_for('login'))

    user_id = session['user_id']

    if request.method == 'POST':
        name = request.form['name'].strip()
        type_ = request.form['type'].strip()

        if not name or not type_:
            flash("Category name and type cannot be empty.", "danger")
        else:
            try:
                cursor.execute(
                    "INSERT INTO category (user_id, name, type) VALUES (%s, %s, %s)",
                    (user_id, name, type_)
                )
                db.commit()
                flash("Category added successfully!", "success")
            except IntegrityError:
                flash("Category already exists.", "warning")

        return redirect(url_for('categories'))

    cursor.execute("SELECT * FROM category WHERE user_id=%s", (user_id,))
    categories = cursor.fetchall()
    return render_template('categories.html', categories=categories)


@app.route("/categories/edit/<int:id>", methods=["POST"])
def edit_category(id):
    if "user_id" not in session:
        return redirect(url_for("login"))

    user_id = session["user_id"]
    name = request.form.get("name", "").strip()
    type_ = request.form.get("type", "").strip()

    if not name or not type_:
        flash("Both fields are required.", "danger")
    else:
        cursor.execute(
            "UPDATE category SET name=%s, type=%s WHERE id=%s AND user_id=%s",
            (name, type_, id, user_id)
        )
        db.commit()
        flash("Category updated successfully!", "success")

    return redirect(url_for("categories"))


@app.route("/categories/delete/<int:id>")
def delete_category(id):
    if "user_id" not in session:
        return redirect(url_for("login"))

    user_id = session["user_id"]
    cursor.execute("DELETE FROM category WHERE id=%s AND user_id=%s", (id, user_id))
    db.commit()
    flash("Category deleted successfully!", "danger")
    return redirect(url_for("categories"))


@app.route('/logout')
def logout():
    session.pop('user_id', None)
    flash("Logged out successfully.")
    return redirect(url_for('login'))


if __name__ == '__main__':
    app.run(debug=True)
