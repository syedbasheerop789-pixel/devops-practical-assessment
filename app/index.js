const express = require("express");

const app = express();
const PORT = process.env.PORT || 3000;

// Health Check Endpoint
app.get("/health", (req, res) => {
    res.status(200).json({
        status: "UP",
        message: "Application is healthy"
    });
});

// Home Endpoint
app.get("/", (req, res) => {
    res.send("Hello DevOps Assessment 🚀");
});

// Start server only when running directly
if (require.main === module) {
    app.listen(PORT, () => {
        console.log(`Server is running on http://localhost:${PORT}`);
    });
}

// Export app for testing
module.exports = app;