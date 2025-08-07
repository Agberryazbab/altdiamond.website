from scrape import BeautifulSoup

# Sample HTML content
html_content = """
<html>
  <head><title>Sample Page</title></head>
  <body>
    <h1>Welcome to Beautiful Soup</h1>
    <p class="description">This is a simple example.</p>
    <a href="serviceofficeonline.com" id="link1">Example Link</a>
  </body>
</html>
"""

# Parse the HTML
soup = BeautifulSoup(html_content, 'lxml')

# Access elements
print(soup.title.text)  # Output: Sample Page
print(soup.h1.text)     # Output: Welcome to Beautiful Soup
print(soup.find('p', class_='description').text)  # Output: This is a simple example.
print(soup.a['href'])   # Output: serviceofficeonline.com
