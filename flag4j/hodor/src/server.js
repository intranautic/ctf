const express = require("express");
const bodyParser = require("body-parser");
const mongoose = require("mongoose");
const fs = require("fs");
const bcrypt = require("bcryptjs");

const config = require("./config");
const pageRoutes = require("./routes/pages");
const apiAuthRoutes = require("./routes/api/auth");
const apiFileRoutes = require("./routes/api/files");
const apiProfileRoutes = require("./routes/api/profile");
const apiReport = require("./routes/api/report");
const User = require("./models/user");
const File = require("./models/file");
const { join } = require("path");

const app = express();
const port = 3000;

// Middleware & Configuration
app.set("view engine", "ejs");
app.set("views", "views");
app.use(express.static("public"));

app.use(bodyParser.json({ limit: "20mb" }));

// Setup the database
function setupDb() {
    mongoose.connect(config.dbURL)
    .then(() => console.log("Successfully connected to the MongoDB database."))
    .catch(err => console.log("Unable to connect to the MongoDB database. Error: " + err.message));   
}

// Create an admin user and a flag file
function setupChallenge() {
    User.findOne({ username: "admin" }).then((user) => {
        if (user) {
            console.log("Administrator user already exists. Skipping this function...");
            return;
        }
        const adminUser = new User({
            username: "admin",
            password: bcrypt.hashSync(config.adminPassword, 8),
            isAdmin: true
        });
        adminUser.save().then((insertedUser) => {
            console.log("Admin user created successfully with password: " + config.adminPassword);
            const flagPath = join(__dirname, "./public/uploads/flag.txt");
            const flagFile = new File({
                filename: "flag.txt",
                path: flagPath,
                owner: insertedUser._id
            });
            flagFile.save().then(() => {
                console.log("Flag file created successfully.");
            }).catch((err) => {
                console.log("Error creating flag file. Error: " + err.message);
            });
            fs.writeFileSync(flagPath, process.env.FLAG_1);

        }).catch((err) => {
            console.log("Error creating admin user. Error: " + err.message);
        });
    }).catch(err => {
        console.log("Error finding admin user. Error: " + err.message);
    });
}

// Routes
app.use("/api/auth", apiAuthRoutes);
app.use("/api/files", apiFileRoutes);
app.use("/api/profile", apiProfileRoutes);
app.use("/api/report", apiReport);
app.use("/", pageRoutes);

// Error handling
app.use((err, req, res, next) => {
    const statusCode = err.statusCode || 500;
    const errorMessage = err.message || err.stack;
    res.status(statusCode).send({ success: false, message: errorMessage });
});

app.listen(port, () => {
    setupDb();
    setupChallenge();
    console.log(`Server running on port ${port}`);
    console.log(`Visit the website at http://localhost:${port}`);
});
