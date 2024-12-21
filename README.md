# Kin OCR Service

A Ruby application that processes a single input file and outputs summaries and resolutions for policy numbers. The input file is located at `<repository-directory>/lib/kin/files/input.txt`.

## Requirements

- Ruby 3.1.2
- Bundler (to manage dependencies)

## Setup Instructions

Follow these steps to set up and run the application:

1. Clone the repository:
   ```bash
   git clone <repository-url>

2. Navigate into the repository directory:
   ```bash
   cd <repository-directory>

3. Install the necessary dependencies:
   ```bash
   bundle install

4. Navigate into the lib directory:
   ```bash
   cd lib

5. Run the main script:
   ```bash
   ruby main.rb

## Assumptions

- The application processes a single input file located at `<repository-directory>/lib/kin/files/input.txt`.
- The input file must be properly formatted as expected by the application.

## Expected output

The application will print two lines per entry read from the input file:  
- the initial policy number
- the results of the resolved policy number.

Expected results from the included input file:  
   ```bash
   000000000 
   000000000 


   111111111 ERR
   111111111 AMB


   222222222 ERR
   222222222 ERR


   333333333 ERR
   333333333 AMB


   444444444 ERR
   444444444 ERR


   555555555 ERR
   555555555 AMB


   666666666 ERR
   666666666 AMB


   777777777 ERR
   777777777 AMB


   888888888 ERR
   888888888 AMB


   999999999 ERR
   999999999 AMB


   123456789 
   123456789 


   723456789 ERR
   723456789 AMB


   ?00000000 ILL
   ?00000000 AMB


   888888888 ERR
   888888888 AMB


   664371495 ERR
   664371495 AMB


   ????????? ILL
   000000000 


   191052332 ERR
   191052332 AMB


   3???????? ILL
   3???????? ILL


   90??????9 ILL
   90??????9 ILL


   666666666 ERR
   666666666 AMB


   012399856 ERR
   012399856 AMB


   444444444 ERR
   444444444 ERR


   259888827 ERR
   259888827 AMB


   590?????? ILL
   590?????? ILL


   ?22222222 ILL
   ?22222222 ILL


   701?????? ILL
   701?????? ILL


   611????5? ILL
   611????5? ILL


   333333333 ERR
   333333333 AMB


   999999990 
   999999990 


   237?????? ILL
   237?????? ILL


   41??????? ILL
   41??????? ILL



