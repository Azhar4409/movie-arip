# TODO: Integrate OMDb API into Flutter Movie App

## Steps to Complete

1. **Add HTTP dependency to pubspec.yaml**
   - [x] Add `http: ^1.2.1` to dependencies in pubspec.yaml
   - [x] Run `flutter pub get` to install the package

2. **Create movie service file (lib/movie_service.dart)**
   - [x] Implement functions to fetch movie list and movie details from OMDb API
   - [x] Use the provided API key: 584779bb
   - [x] Handle JSON parsing and error handling

3. **Update home_page.dart**
   - [x] Replace dummy data with API calls to fetch movies
   - [x] Add loading state and error handling
   - [x] Update the movie list display

4. **Update movie_detail_page.dart**
   - [x] Fetch detailed movie information using the movie ID
   - [x] Display real synopsis, poster, and other details
   - [x] Add trailer button functionality if possible

5. **Test the integration**
   - [x] Run the app and verify API calls work
   - [x] Check for any errors or missing data
