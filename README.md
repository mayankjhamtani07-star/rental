# 🏖️ EscapeBay Travel — Villa Rental Website

A full-stack villa rental booking platform built with PHP, MySQL, HTML, CSS, and JavaScript. Users can browse villas, check availability, make bookings, submit enquiries, and manage their profiles. Admins can manage everything via a dedicated dashboard.

---

## 🌐 Live Demo

> Run locally via XAMPP — see [Local Setup](#️-local-setup)

---

## 📸 Features

### 👤 User Side

#### Homepage (`index.php`)
- Villa cards fetched from database with image sliders
- Availability search by check-in / check-out date
- Booking form with **conflict detection** — prevents double booking on same dates
- Automatic **booking confirmation email** sent to guest after booking
- **Enquiry / Contact form** — saves to DB + sends confirmation email to user
- Customer **reviews** with star ratings displayed dynamically
- **FAQ section** loaded from database
- Google Maps embedded for 3 villa locations

#### Login & Register (`login.php`)
- Register with first name, last name, email, password
- Login with email + password using session management
- Navbar dynamically shows user dropdown or login button based on session

#### Profile (`profile.php`)
- View and update personal details — name, password, address, gender, birthday, marital status

#### My Bookings (`bookings.php`)
- View all past and upcoming bookings
- Shows **Upcoming** or **Expired** status per booking
- After stay — **"Share Your Experience"** review button appears (only if not already reviewed)
- Star rating modal to submit review directly from booking history

#### Gallery (`gallery.php`)
- Images fetched from `gallery` database table
- Lightbox viewer with previous/next navigation

#### Other Pages
- `privacy.php` — Privacy Policy
- `terms.php` — Terms & Conditions

---

### 🔧 Admin Panel (`admin/`)

#### Admin Login (`index.php`)
- Secure login with username & password
- **Remember Me** cookie to auto-fill credentials on next visit
- Session-based authentication — redirects to dashboard if already logged in

#### Dashboard (`dashboard.php`)
- Overview stats — total registered users, bookings, enquiries, villas, reviews, gallery images
- Quick snapshot of entire platform activity

#### Villa Management
- **Add Villa** (`addvilla.php`) — upload main image + 3 gallery images, set name, price, discount
- **View Villas** (`viewvilla.php`) — see all villas, activate or deactivate them (controls visibility on homepage)

#### Booking Management (`booking.php`)
- View all bookings made by users
- See guest name, phone, email, villa, check-in, check-out, amount

#### Enquiry Management (`enquiry.php`)
- View all contact/enquiry form submissions from users
- See name, phone, email, and message

#### Gallery Management
- **Add Gallery** (`addgallery.php`) — upload new images to the public gallery
- **View Gallery** (`viewgallery.php`) — manage all gallery images, activate/deactivate

#### FAQ Management
- **Add FAQ** (`addfaq.php`) — add new frequently asked questions with answers
- **View FAQs** (`viewfaq.php`) — manage all FAQs, activate/deactivate visibility

#### Reviews (`reviews.php`)
- View all reviews submitted by users after their stay
- See reviewer name, villa, star rating, message, and date

#### Contact Info (`contact.php` / `cp.php`)
- View current site contact details
- Update phone number, email, Instagram handle, and address shown in the footer

---

## 🛠️ Tech Stack

| Layer | Technology |
|---|---|
| Backend | PHP (procedural) |
| Database | MySQL |
| Frontend | HTML5, CSS3, JavaScript |
| Animations | GSAP, Lenis (smooth scroll) |
| Icons | Font Awesome 6 |
| Email | PHP `mail()` via XAMPP Sendmail + Gmail SMTP |
| Server | Apache (XAMPP) |

---

## 🗄️ Database Tables

| Table | Description |
|---|---|
| `reg` | Registered users (name, email, password, profile info) |
| `villa` | Villa listings (name, images, price, discount, status) |
| `booking` | Booking records (villa, guest, check-in, check-out, amount) |
| `enquiry` | Contact/enquiry form submissions |
| `review` | User reviews (name, villa, star rating, message, date) |
| `gallery` | Gallery images (image name, status) |
| `faq` | Frequently asked questions (question, answer, status) |
| `contact` | Site contact info (phone, email, Instagram, address) |
| `admin_panel` | Admin credentials |

---

## 🔁 Database Flow

```
User registers        →  reg table
User logs in          →  session set (loginID, loginEmail)
User books villa      →  conflict check → booking table → confirmation email sent
User enquires         →  enquiry table → confirmation email sent
User submits review   →  review table
Admin adds villa      →  villa table
Admin uploads image   →  gallery table
Admin updates contact →  contact table
```

---

## ⚙️ Local Setup

### Requirements
- [XAMPP](https://www.apachefriends.org/) (PHP 7.4+ & MySQL)

### Steps

1. Clone the repository:
   ```bash
   git clone https://github.com/mayankjhamtani07-star/rental.git
   ```

2. Move the folder to your XAMPP `htdocs` directory:
   ```
   C:\xampp\htdocs\rental
   ```

3. Import the database:
   - Open `http://localhost/phpmyadmin`
   - Create a database named `rental`
   - Click **Import** → select `rental (1).sql` → click **Go**

4. Configure the database connection in `connection.php`:
   ```php
   $con = mysqli_connect("localhost", "root", "", "rental");
   ```

5. Configure email (optional) — see [Email Setup](#-email-setup)

6. Start Apache & MySQL in XAMPP, then visit:
   ```
   http://localhost/rental/
   ```

7. Admin panel:
   ```
   http://localhost/rental/admin/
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
├── admin/                  # Admin panel
│   ├── index.php           # Admin login
│   ├── dashboard.php       # Stats dashboard
│   ├── addvilla.php        # Add villa
│   ├── viewvilla.php       # Manage villas
│   ├── booking.php         # View bookings
│   ├── enquiry.php         # View enquiries
│   ├── addgallery.php      # Upload gallery images
│   ├── viewgallery.php     # Manage gallery
│   ├── addfaq.php          # Add FAQs
│   ├── viewfaq.php         # Manage FAQs
│   ├── reviews.php         # View reviews
│   ├── contact.php         # View contact info
│   ├── cp.php              # Update contact info
│   ├── connection.php      # Admin DB connection
│   ├── header.php          # Admin header
│   ├── la.php              # Admin sidebar
│   └── html.php            # Admin HTML head
├── images/                 # Static frontend images
├── gallery-store/          # Villa images uploaded via admin
├── index.php               # Homepage
├── login.php               # Login/Register modal
├── bookings.php            # User booking history + reviews
├── profile.php             # User profile management
├── gallery.php             # Public gallery page
├── privacy.php             # Privacy policy
├── terms.php               # Terms & conditions
├── navbar.php              # Shared navigation bar
├── footer.php              # Shared footer
├── connection.php          # DB connection
├── logout.php              # Session logout
├── lightbox.js             # Lightbox script
├── res.css                 # Main stylesheet
├── script.js               # Main JavaScript
└── rental (1).sql          # Database dump
```

---

## ⚠️ Security Notes

> This project was built for **learning/portfolio purposes**. Before deploying to production:

- Use **prepared statements** to prevent SQL injection
- **Hash passwords** using `password_hash()` / `password_verify()`
- Move DB credentials to environment variables (`.env`)
- Remove plain-text password from admin "Remember Me" cookie
- Enable HTTPS
- Validate and sanitize all user inputs server-side

---

## 👨‍💻 Team

Made with ❤️ by **5 Sherrrrrrrr 🚀**

---

## 📄 License

This project is open-source and available under the [MIT License](LICENSE).
