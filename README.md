# ⚠️ **Note: This project is not finished. Validations are not working.**
# Car Mileage Log

A Ruby on Rails application for logging car mileage and job site visits.

## Features
- Log drives with start and end kilometers
- Track job sites
- Validate drive continuity and status
- CRUD operations for drive logs and job sites

## Setup
1. Clone the repository:
	```bash
	git clone <repo-url>
	cd car_mileage_log
	```
2. Install dependencies:
	```bash
	bundle install
	```
3. Set up the database:
	```bash
	rails db:setup
	```
4. Start the server:
	```bash
	rails server
	```

## Usage
- Access the app at [http://localhost:3000](http://localhost:3000)
- Create and manage drive logs and job sites
- End drives and validate mileage continuity

## Testing
Run tests with:
```bash
rails test
```

## Contributing
Pull requests are welcome. For major changes, please open an issue first to discuss what you would like to change.

## License
MIT
