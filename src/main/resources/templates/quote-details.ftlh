
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Quote Details</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f4f4;
            margin: 0;
            padding: 40px;
        }

        .container {
            max-width: 700px;
            margin: 60px auto;
        }

        .quote-card {
            background: white;
            padding: 40px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.08);
        }

        .content {
            font-size: 26px;
            line-height: 1.6;
            color: #333;
        }

        .author {
            margin-top: 25px;
            color: #555;
            font-size: 18px;
        }

        .category {
            margin-top: 15px;
            color: #2563eb;
        }

        .date {
            margin-top: 10px;
            color: #888;
            font-size: 13px;
        }

        a {
            display: inline-block;
            margin-top: 25px;
            color: #2563eb;
            text-decoration: none;
        }
    </style>
</head>

<body>

<div class="container">

    <div class="quote-card">

        <div class="content">
            "${quote.content}"
        </div>

        <div class="author">
            — ${quote.author}
        </div>

        <div class="category">
            Category: ${quote.category!"Uncategorized"}
        </div>

        <div class="date">
            Created: ${quote.createdAt!"Not available"}
        </div>

        <a href="/quotes">
            ← Back to all quotes
        </a>

    </div>

</div>

</body>
</html>
