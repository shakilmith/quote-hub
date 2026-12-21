<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add a New Quote</title>

    <style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }

    body {
        font-family: Arial, sans-serif;
        background: #f4f5f7;
        min-height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        padding: 24px;
        color: #222;
    }

    .form-container {
        width: 100%;
        max-width: 550px;
        background: #fff;
        padding: 35px;
        border-radius: 12px;
        box-shadow: 0 5px 25px rgba(0, 0, 0, 0.06);
    }

    .form-container h2 {
        font-size: 26px;
        margin-bottom: 8px;
    }

    .form-description {
        color: #777;
        font-size: 14px;
        margin-bottom: 28px;
    }

    .form-group {
        margin-bottom: 20px;
    }

    label {
        display: block;
        font-size: 24px;
        font-weight: 600;
        margin-bottom: 9px;
        margin-top: 12px;
    }

    input,
    textarea,
    select {
        width: 100%;
        padding: 12px 14px;
        border: 1px solid #ddd;
        border-radius: 7px;
        font-size: 15px;
        font-family: inherit;
        outline: none;
        background: #fff;
        transition: border-color 0.2s;
    }

    textarea {
        resize: none;
        min-height: 140px;
        line-height: 1.6;
    }

    input:focus,
    textarea:focus,
    select:focus {
        border-color: #555;
    }

    .submit-btn {
        width: 100%;
        padding: 13px;
        border: none;
        border-radius: 7px;
        background: #222;
        color: #fff;
        font-size: 15px;
        font-weight: 600;
        cursor: pointer;
        transition: background 0.2s;
    }

    .submit-btn:hover {
        background: #444;
    }

    .back-link {
        display: block;
        text-align: center;
        margin-top: 20px;
        color: #666;
        font-size: 14px;
        text-decoration: none;
    }

    .back-link:hover {
        color: #222;
    }

    @media (max-width: 480px) {
        .form-container {
            padding: 25px 20px;
        }

        .form-container h2 {
            font-size: 23px;
        }
    }
</style>
</head>
<body>

    <div class="form-container">
    <h2>Add New Quote</h2>
    <p class="form-description">
    Share an inspiring thought with the world.
    </p>
        <form action="/quotes/save" method="post">
            <div class="form-group">
                <label for="content">Content</label>
                <br/>
                <textarea
                id="content"
                name="content"
                rows="5"
                maxlength="1000"
                required></textarea>
            </div>

            <div>
                <label for="author">Author</label>
                <input
                type="text"
                id="author"
                name="author"
                required
                />
            </div>

            <div>
        <label for="category">Category</label>
        <select id="category" name="category" required>
            <option value="">Select Category</option>
            <#list categories as category>
            <option value="${category}">
                ${category}
            </option>
            </#list>
        </select>
    </div>
            <br/>
            <button type="submit" class="submit-btn">Save a Quote</button>
        </form>
        <div>
            <a href="/quotes" class="back-link">Back to Quotes</a>
        </div>
</div>

</body>
</html>