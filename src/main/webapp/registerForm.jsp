<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Volunteer Registration</title>

<style>

/* ---------- Responsive, scaled form CSS ---------- */

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: "Inter", sans-serif;
}

/* page background */
body {
    background: #eaf5ea;
    padding: 20px;
    display: flex;
    justify-content: center;
    align-items: center;
    background-image: url(./img/imgReg.jpeg);
    height: 100vh;
    background-position: center;
    background-repeat: no-repeat;
    background-size: cover;
}


.form-container {
    --form-width: 520px;
    --form-fs: 14px;               /* base font size for the form (adjust if needed) */
    width: 100%;
    max-width: var(--form-width);
    background: #ffffff;
    padding: 22px;                 /* padding reduced a bit to fit */
    border-radius: 18px;
    box-shadow: 0px 6px 25px rgba(0,0,0,0.12);
    border-left: 6px solid #2d8a41;
    border-right: 6px solid #2d8a41;

    height: 580px;                 /* fixed height as requested */
    display: flex;
    flex-direction: column;
    overflow: hidden;
    font-size: var(--form-fs);     /* set base font-size for rem calculations */
    line-height: 1.3;
}

/* Headings scale with the form base font-size */
h1 {
    text-align: center;
    color: #2d8a41;
    font-size: 1.8rem;   /* = ~25px when --form-fs is 14px */
    margin-bottom: 10px;
    font-weight: 800;
}

h2.section-title {
    margin: 12px 0 8px;
    font-size: 1.15rem;  /* ~16px */
    color: #145a23;
    font-weight: 700;
    border-bottom: 2px solid #6abd81;
    padding-bottom: 4px;
}

/* Labels & fields scale using rems */
label {
    font-weight: 600;
    margin-top: 8px;
    display: block;
    font-size: 0.95rem; /* ~13.3px */
    color: #2d2d2d;
}

/* Inputs: smaller paddings, consistent heights, scale with font-size */
input, select, textarea {
    width: 100%;
    padding: 0.5rem;              /* ~7px */
    margin-top: 6px;
    border: 1px solid #b9d8c0;
    border-radius: 8px;
    font-size: 0.95rem;           /* matches label size */
    background: #f5fbf5;
    line-height: 1.2;
    box-sizing: border-box;
    max-height: 2.4rem;           /* prevent inputs from being too tall */
}

/* allow normal auto height but cap for inputs */
input[type="date"],
input[type="text"],
input[type="email"],
input[type="password"],
select {
    height: 2.4rem;               /* ~34px */
}

/* textarea a bit taller but still proportional */
textarea {
    height: calc(4.6 * 0.95rem);  /* scales with base font-size, ~44px */
    resize: none;
}

/* Radio group */
.radio-group {
    margin-top: 8px;
    display: flex;
    gap: 10px;
    align-items: center;
    font-size: 0.95rem;
}

.radio-group input[type="radio"] {
    width: 1rem;
    height: 1rem;
    margin-right: 6px;
}

/* Steps container consumes remaining vertical space */
.step {
    flex: 1;
    display: none;
    overflow: hidden;
    padding-right: 6px; /* avoid overlap with absolute footer */
}

.step.active {
    display: block;
}

/* Buttons: fixed bottom area inside the form container */
.nav-buttons {
    position: absolute;           /* pinned relative to page */
    left: 50%;
    transform: translateX(-50%);
    bottom: calc((100vh - 550px) / 2 + 18px); /* visually center bottom inside viewport & align with form */
    width: calc(var(--form-width) - 44px);    /* form width minus horizontal padding */
    max-width: 520px;
    display: flex;
    justify-content: space-between;
    gap: 10px;
    pointer-events: none;         /* prevent double clicks outside buttons area while animating steps */
}

/* make the actual buttons clickable and style them */
.nav-buttons button {
    pointer-events: auto;
    width: 48%;
    background: #2d8a41;
    color: #fff;
    padding: 0.6rem 0;
    border: none;
    border-radius: 10px;
    font-size: 0.98rem;
    cursor: pointer;
    font-weight: 700;
}

/* hover state */
.nav-buttons button:hover {
    background: #1f6b31;
}

/* small-screen adjustments */
@media (max-width: 420px) {
    .form-container {
        --form-width: 360px;
        --form-fs: 13px;
        padding: 16px;
        height: 520px;
    }

    h1 { font-size: 1.5rem; }
    h2.section-title { font-size: 1.05rem; }

    input[type="date"],
    input[type="text"],
    input[type="email"],
    input[type="password"],
    select {
        height: 2.2rem;
    }

    textarea { height: calc(4.2 * 0.95rem); }
    .nav-buttons {
        bottom: calc((100vh - 520px) / 2 + 14px);
        width: calc(var(--form-width) - 32px);
    }

    .nav-buttons button { font-size: 0.92rem; padding: 0.5rem 0; }
}


/* --- STEP 1 SUPER SMALL FIELDS --- */
.step:first-of-type label {
    font-size: 0.75rem;      /* smaller label text */
    margin-top: 4px;         /* less spacing */
}

.step:first-of-type input {
    padding: 0.25rem;        /* tighter padding */
    font-size: 0.75rem;      /* smaller text */
    height: 1.7rem;          /* smaller input height */
}

.step:first-of-type select {
    padding: 0.25rem;
    font-size: 0.75rem;
    height: 1.9rem;
}

.step:first-of-type textarea {
    height: 60px;            /* smaller textarea */
    padding: 0.3rem;
    font-size: 0.75rem;
}


.step:first-of-type .radio-group {
    gap: 4px;
    font-size: 0.75rem;
}

.step:first-of-type .radio-group input[type="radio"] {
    width: 0.75rem;
    height: 0.75rem;
}

/* Date input */
.step:first-of-type input[type="date"] {
    height: 1.7rem;
}

</style>
</head>

<body>

<div class="form-container">

    <h1>Volunteer Registration</h1>

    <form action="RegisterServlet" method="post">

        <!-- STEP 1 -->
        <div class="step active">
            <h2 class="section-title">Personal Information</h2>

            <label>Username:</label>
            <input type="text" name="username">

            <label>Email:</label>
            <input type="email" name="email">

            <label>Contact Number:</label>
            <input type="text" name="contact">

            <label>Gender:</label>
            <div class="radio-group">
                <label><input type="radio" name="gender" value="male"> Male</label>
                <label><input type="radio" name="gender" value="female"> Female</label>
                <label><input type="radio" name="gender" value="other"> Other</label>
            </div>

            <label>Date of Birth:</label>
            <input type="date" name="dob">

            <div class="nav-buttons">
                <button type="button" onclick="nextStep()">Next</button>
            </div>
        </div>

        <!-- STEP 2 -->
        <div class="step">
            <h2 class="section-title">Health Information</h2>

            <label>Blood Group:</label>
            <select name="blood_group">
                <option value="">Select</option>
                <option>A+</option><option>A-</option>
                <option>B+</option><option>B-</option>
                <option>O+</option><option>O-</option>
                <option>AB+</option><option>AB-</option>
            </select>

            <div class="nav-buttons">
                <button type="button" onclick="prevStep()">Previous</button>
                <button type="button" onclick="nextStep()">Next</button>
            </div>
        </div>

        <!-- STEP 3 -->
        <div class="step">
            <h2 class="section-title">Address Information</h2>

            <label>State:</label>
            <select id="stateSelect" name="state">
                <option value="">Select State</option>
                <option>Delhi</option>
                <option>Maharashtra</option>
                <option>Karnataka</option>
                <option>Uttar Pradesh</option>
                <option>Punjab</option>
                <option>Bihar</option>
                <option>Haryana</option>
                <option>Tamil Nadu</option>
                <option>Kerala</option>
                <option>Rajasthan</option>
                <option>Madhya Pradesh</option>
                <option>Gujarat</option>
            </select>

            <label>City:</label>
            <select id="citySelect" name="city">
                <option value="">Select City</option>
            </select>

            <div class="nav-buttons">
                <button type="button" onclick="prevStep()">Previous</button>
                <button type="button" onclick="nextStep()">Next</button>
            </div>
        </div>

        <!-- STEP 4 -->
        <div class="step">
            <h2 class="section-title">Additional Questions</h2>

            <label>Do you have prior volunteering experience?</label>
            <select name="experience">
                <option value="">Select</option>
                <option>Yes</option>
                <option>No</option>
            </select>

            <label>Why do you want to volunteer?</label>
            <textarea name="reason"></textarea>

            <div class="nav-buttons">
                <button type="button" onclick="prevStep()">Previous</button>
                <button type="submit">Register</button>
            </div>
        </div>

    </form>

</div>

<script>
let currentStep = 0;
const steps = document.querySelectorAll(".step");

function showStep(index) {
    steps.forEach((step, i) => {
        step.classList.toggle("active", i === index);
    });
}

function nextStep() {
    if (currentStep < steps.length - 1) {
        currentStep++;
        showStep(currentStep);
    }
}

function prevStep() {
    if (currentStep > 0) {
        currentStep--;
        showStep(currentStep);
    }
}


// AUTO CITY FILL
const cityData = {
    "Delhi": ["New Delhi", "Dwarka", "Rohini", "Saket"],
    "Maharashtra": ["Mumbai", "Pune", "Nagpur"],
    "Karnataka": ["Bengaluru", "Mysuru"],
    "Uttar Pradesh": ["Lucknow", "Noida", "Kanpur", "Agra"],
    "Punjab": ["Amritsar", "Jalandhar", "Ludhiana"],
    "Haryana": ["Gurgaon", "Faridabad"],
    "Tamil Nadu": ["Chennai", "Coimbatore"],
    "Kerala": ["Kochi", "Thiruvananthapuram"],
    "Rajasthan": ["Jaipur", "Udaipur"],
    "Gujarat": ["Ahmedabad", "Surat"]
};

document.getElementById("stateSelect").addEventListener("change", function() {
    let state = this.value;
    let citySelect = document.getElementById("citySelect");

    citySelect.innerHTML = "<option>Select City</option>";

    if (cityData[state]) {
        cityData[state].forEach(city => {
            let option = document.createElement("option");
            option.textContent = city;
            citySelect.appendChild(option);
        });
    }
});
</script>

</body>
</html>
