# DataPulse

DataPulse is a small dashboard to see how your websites are doing in search. You add your website, upload a CSV file with the daily data and it shows you the impressions, clicks, CTR and average position over time. The backend is made in Rails, the frontend is in Vue and the databse is PostgreSQL.

To run it you only need Docker. Run `docker compose up --build` in the project folder and then open http://localhost:8080 in your browser. The demo data is added automaticaly on the first start, so you dont need to do anything else. You can login with `saim@datapulse.com` and password `12345678`, or just make your own account.

If you dont have a CSV file there are some sample ones in the `frontend/public/samples` folder, all the data in them is made up. To run the backend tests use `docker compose run --rm backend bin/rails test` and for the frontend use `docker compose run --rm --build frontend-tests`. The API details are in `docs/openapi.yaml`.

Right now it is only for local use and the CSV files can't be biger than 2 MB. Later I want to add comparing of two date ranges and exporting the data.
