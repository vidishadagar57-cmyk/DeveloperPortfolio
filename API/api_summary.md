# API Summary

## What is a REST API?

A REST API is a way for applications to communicate over the internet using HTTP requests and responses. It allows different software systems to exchange data in a standard format.

## HTTP Status Codes

- **200 OK** – The request was successful, and the server returned the requested resource.
- **404 Not Found** – The requested resource could not be found on the server.

## jq Filter Used

```jq
{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}
```

### Explanation

- `name` → Displays the GitHub account name.
- `repos` → Displays the number of public repositories.
- `followers` → Displays the number of followers.
- `joined` → Displays the account creation date.


