<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f4f4;
            margin: 0;
            padding: 40px;
        }

        .container {
            max-width: 900px;
            margin: auto;
        }

        h1 {
            text-align: center;
            margin-bottom: 30px;
        }

        .quote-card {
            background: white;
            padding: 25px;
            margin-bottom: 20px;
            border-radius: 8px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.08);
        }

        .content {
            font-size: 20px;
            line-height: 1.6;
        }

        .author {
            color: #666;
            margin-top: 15px;
        }

        .category {
            color: #2563eb;
            font-size: 13px;
            margin-top: 8px;
        }

        a {
            display: inline-block;
            margin-top: 12px;
            color: #2563eb;
            text-decoration: none;
        }

        a:hover {
            text-decoration: underline;
        }

        .delete-btn{
    padding: 8px 16px;
    background-color: #2563eb;
    color: white;
    border: none;
    border-radius: 5px;
    cursor: pointer;
    font-size: 15px;
    transition: background-color 0.2s ease;
    margin-top: 12px;
        }

        .edit-btn {
    padding: 8px 16px;
    background-color: #2563eb;
    color: white;
    border: none;
    border-radius: 5px;
    cursor: pointer;
    font-size: 15px;
    transition: background-color 0.2s ease;
}

.edit-btn:hover {
    background-color: #1d4ed8;
    text-decoration: none;
}

.edit-btn:active {
    transform: scale(0.98);
}

.delete-btn:hover {
    background-color: #1d4ed8;
}
.action-group{
    display: flex;
    justify-content: start;
    align-items: flex-start;
    gap: 12px;
}
        
    </style>
</head>
<body>
    
    <div>
        <a href="/quotes/new">Add New Quote</a>
    </div>

    <div class="container">

    <h1>All Quotes</h1>

    <#if quotes?has_content>

        <#list quotes as quote>

            <div class="quote-card">

                <div class="content">
                    "${quote.content}"
                </div>

                <div class="author">
                    — ${quote.author}
                </div>

                <div class="category">
                    ${quote.category!"Uncategorized"}
                </div>

            <div class="action-group">
            <a href="/quotes/edit/${quote.id}" class="edit-btn">
                Edit
            </a>

            <form action="/quotes/delete/${quote.id}" method="post"
                  onsubmit="return confirm('Are you sure you want to delete this quote?');">

                <button type="submit" class="delete-btn">
                    Delete
                </button>

            </form>

        </div>

            </div>

        </#list>

    <#else>

        <p>No quotes available.</p>

    </#if>

</div>
</body>
</html>