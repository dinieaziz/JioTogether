## Table of Contents

1. [Overview](#overview)
2. [Repository Structure](#repository-structure)
3. [Getting Started](#getting-started)

## Overview

## Repository Structure
```
activity-service/ (code for activity and user activity CRUD)

points-rewards-service/ (code for reward and user reward CRUD)

README.md (this file)
```

## Getting Started
1. Install GO

On Mac:
```
brew install go
```

2. Install Swaggo API
```
go install github.com/swaggo/swag/cmd/swag@latest
```

3. Make sure your GO Path is on the PATH environment variable
```
nano/vim .zshrc
```
and add
```
export PATH=$(go env GOPATH)/bin:$PATH
```

4. Ensure services' docs are updated then run the service locally
```
cd <service_folder>
swag init
go run .
```

5. Head to swagger documentations for testing!
- activity-service: [http://localhost:5002/swagger/index.html](http://localhost:5002/swagger/index.html)
- point-reward-service: [http://localhost:5003/swagger/index.html](http://localhost:5003/swagger/index.html)

