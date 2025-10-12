# README

This README would normally document whatever steps are necessary to get the
application up and running.

Things you may want to cover:

### Tech requirements
* Ruby 3.2
* Rails 8.0.2+
* No Database
* System dependencies (No special to mention)
* Configuration
   - `config.ru` is modified to work with `lamby` rubygem
   - A `lamby.rb` file is created in the root folder. That is the handler called from config.ru

#### What is config.ru?
The config.ru file is a Rack configuration file.
`.ru` stands for Rack Up.

It tells a Rack-compatible server (like Puma, Thin, or Unicorn) how to start your Rails app.
Essentially, it’s the entry point for the server.

In this app, we modified the file to point to `lamby.rb` file

### Deployment instructions

We need to make sure sam cli is installed.
Can check the version: `sam -V`

The app is deployed in the AWS as a serverless. API Gateway is there to serve proxy HTTP request.


### Build an extension
`sam build --use-container`

`sam deploy --guided`

Output:
```bash
Setting default arguments for 'sam deploy'
	=========================================
	Stack Name [sam-app]: rails-lamby
	AWS Region [ap-south-1]: 
	#Shows you resources changes to be deployed and require a 'Y' to initiate deploy
	Confirm changes before deploy [y/N]: y
	#SAM needs permission to be able to create roles to connect to the resources in your template
	Allow SAM CLI IAM role creation [Y/n]: y
	#Preserves the state of previously provisioned resources when an operation fails
	Disable rollback [y/N]: n
	RailsFunction has no authentication. Is this okay? [y/N]: y
	Save arguments to configuration file [Y/n]: y
	SAM configuration file [samconfig.toml]: 
	SAM configuration environment [default]: 
```
* ...

### Future deployment

`sam build --use-container`

`sam deploy`

### Before deployment

Test locally.
Build: `sam buidl--use-container`

Start the sam `sam local start-api`
And access the app from browser.
