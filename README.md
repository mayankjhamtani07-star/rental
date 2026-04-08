# 🏖️ EscapeBay Travel — Villa Rental Website

A full-stack villa rental booking platform built with PHP, MySQL, HTML, CSS, and JavaScript. Users can browse villas, make bookings, submit enquiries, and manage their profiles. Admins can manage villas, bookings, gallery, FAQs, and reviews via a dedicated dashboard.

---

## 📸 Features

### User Side
- Browse available villas with image sliders
- Check availability by date and book directly
- User registration & login system
- Profile management (name, address, gender, etc.)
- View booking history with check-in/check-out details
- Submit reviews after stay
- Contact/enquiry form
- Gallery with lightbox viewer
- Booking confirmation email sent automatically
- FAQ section
- Privacy Policy & Terms and Conditions pages

### Admin Panel
- Secure admin login
- Dashboard with stats (users, bookings, enquiries, reviews, gallery)
- Add/manage villas (with images, price, discount)
- Manage gallery images
- View and manage bookings
- View enquiries and contact messages
- Manage FAQs
- Manage reviews

---

## 🛠️ Tech Stack

| Layer      | Technology                        |
|------------|-----------------------------------|
| Backend    | PHP (procedural)                  |
| Database   | MySQL                             |
| Frontend   | HTML5, CSS3, JavaScript           |
| Animations | GSAP, Lenis (smooth scroll)       |
| Icons      | Font Awesome 6                    |
| Email      | PHP `mail()` via XAMPP Sendmail   |
| Server     | Apache (XAMPP)                    |

---

## 🗄️ Database Tables

| Table         | Description                        |
|---------------|------------------------------------|
| `reg`         | Registered users                   |
| `villa`       | Villa listings                     |
| `booking`     | Booking records                    |
| `enquiry`     | Contact/enquiry form submissions   |
| `review`      | User reviews                       |
| `gallery`     | Gallery images                     |
| `faq`         | Frequently asked questions         |
| `contact`     | Site contact info (phone, email)   |
| `admin_panel` | Admin credentials                  |

---

## ⚙️ Local Setup

### Requirements
- [XAMPP](https://www.apachefriends.org/) (PHP 7.4+ & MySQL)

### Steps

1. Clone the repository:
   ```bash
   git clone https://github.com/your-username/rental.git
   ```

2. Move the folder to your XAMPP `htdocs` directory:
   ```
   C:\xampp\htdocs\rental
   ```

3. Import the database:
   - Open `phpMyAdmin` → Create a database named `rental`
   - Import the provided SQL file (if included)

4. Configure the database connection in `connection.php`:
   ```php
   $con = mysqli_connect("localhost", "root", "", "rental");
   ```

5. Configure email (optional) — see [Email Setup](#-email-setup)

6. Start Apache & MySQL in XAMPP, then visit:
   ```
   http://localhost/rental/
   ```

---

## 📧 Email Setup

This project uses PHP's `mail()` function via XAMPP's Sendmail with Gmail SMTP.

1. Edit `C:\xampp\php\php.ini`:
   ```ini
   SMTP=smtp.gmail.com
   smtp_port=587
   sendmail_from=your-email@gmail.com
   sendmail_path="\"C:\xampp\sendmail\sendmail.exe\" -t"
   ```

2. Edit `C:\xampp\sendmail\sendmail.ini`:
   ```ini
   smtp_server=smtp.gmail.com
   smtp_port=587
   auth_username=your-email@gmail.com
   auth_password=your-app-password
   force_sender=your-email@gmail.com
   ```

> **Note:** Use a [Gmail App Password](https://myaccount.google.com/apppasswords), not your actual Gmail password. Never commit credentials to GitHub.

---

## 📁 Project Structure

```
rental/
├── admin/              # Admin panel (dashboard, manage villas, bookings, etc.)
├── images/             # Static images used in frontend
├── gallery-store/      # Villa gallery images (uploaded via admin)
├── index.php           # Homepage with booking & enquiry
├── login.php           # Login/Register modal
├── bookings.php        # User booking history
├── profile.php         # User profile management
├── gallery.php         # Public gallery page
├── privacy.php         # Privacy policy
├── terms.php           # Terms & conditions
├── navbar.php          # Shared navigation bar
├── footer.php          # Shared footer
├── connection.php      # DB connection
├── logout.php          # Session logout
├── res.css             # Main stylesheet
└── script.js           # Main JavaScript
```

---

## ⚠️ Security Notes

> This project was built for learning/portfolio purposes. Before deploying to production:

- Use **prepared statements** to prevent SQL injection
- **Hash passwords** using `password_hash()` / `password_verify()`
- Move DB credentials to environment variables (`.env`)
- Enable HTTPS
- Validate and sanitize all user inputs server-side

---

## 👨‍💻 Team

Made with ❤️ by **5 Sherrrrrrrr 🚀**

---

## 📄 License

This project is open-source and available under the [MIT License](LICENSE).
