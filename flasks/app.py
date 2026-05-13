from flask import Flask, render_template, request, redirect, url_for

app = Flask(__name__)

# هذا هو المسار الرئيسي للموقع
@app.route('/')
def home():
    # بيانات ديناميكية (تخيل أنها قادمة من ذكاء اصطناعي أو قاعدة بيانات)
    user_info = {
        "name": "خالد سلمان",
        "major": "الذكاء الاصطناعي",
        "status": "مطور طموح"
    }
    # إرسال البيانات إلى صفحة HTML
    return render_template('index.html', data=user_info)

@app.route('/about')
def about():
    return render_template('about.html')

@app.route('/contact', methods=['GET', 'POST'])
def contact():
    if request.method == 'POST':
        name = request.form['name']
        email = request.form['email']
        message = request.form['message']
        # هنا يمكن حفظ الرسالة في قاعدة بيانات أو إرسال بريد إلكتروني
        return redirect(url_for('home'))
    return render_template('contact.html')

if __name__ == '__main__':
    app.run(debug=True)