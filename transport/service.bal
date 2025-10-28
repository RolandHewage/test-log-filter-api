import ballerina/http;
import ballerina/log;

# A service representing a network-accessible API
# bound to port `9090`.
service / on new http:Listener(9090) {

    # A resource for generating greetings
    # + name - the input string name
    # + return - string name with hello message or error
    resource function get greeting(string name) returns string|error {
        // Send a response back to the caller.
        if name is "" {
            string errorMessage = "Name should not be empty!";
            log:printError(errorMessage);
            return error(errorMessage);
        }
        string responseMessage = "Hello, " + name;
        log:printInfo(responseMessage);
        return responseMessage;
    }
}
