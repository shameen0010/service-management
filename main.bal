import ballerina/http;

type ServiceRequest record {
    int id;
    string customerName;
    string vehicleNumber;
    string issue;
    string status;
};

ServiceRequest[] requests = [];
int nextId = 1;

service /api on new http:Listener(8080) {

    resource function post add(http:Caller caller, http:Request req) returns error? {
        json body = check req.getJsonPayload();
        ServiceRequest newReq = {
            id: nextId,
            customerName: (check body.customerName).toString(),
            vehicleNumber: (check body.vehicleNumber).toString(),
            issue: (check body.issue).toString(),
            status: "Pending"
        };
        requests.push(newReq);
        nextId += 1;
        check caller->respond(newReq.toJson());
    }

    resource function get all() returns ServiceRequest[] {
        return requests;
    }
}