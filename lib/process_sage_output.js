if (send_to_sage.data == null || send_to_sage.data.parsedXml == null) {
  return
}

const result = send_to_sage.data.parsedXml["soapenv:Envelope"]["soapenv:Body"][0];

const resulStatus = result["wss:runResponse"][0].runReturn[0].status[0]["_"];
const resultXml = result["wss:runResponse"][0].runReturn[0].resultXml[0];
const resultMessages = result["multiRef"];

var error_msg = '';
var ReqNum = null;
var Status = 0;
if (resultXml && resultXml["_"] != undefined) {
  const json = JSON.parse(resultXml["_"]);
  //json = JSON.parse(resultXml);
  ReqNum = json.GRP1.O_REQNUM;
  Status = json.GRP1.O_STATUS;
}

resultMessages.forEach(m => 
  error_msg += (m.type[0] == "2" || m.type[0] == "3" ? m.message[0] + "\n" : "")
);
console.log(error_msg);

if (resulStatus == "0") { // error
  utils.showNotification({ title: "SAGE import failed", description: "Sage errors: " + error_msg, notificationType: "error", duration: 10 });
} else if (resulStatus == "1") { // success?
  const poMessage = resultMessages.find(m => m.type[0] == "1" && m.message[0].startsWith("|Creation of "));
  //console.log(poMessage);
  if (poMessage) {
    const po = poMessage.message[0].replace("|Creation of ", "");
    if (po != "") {
      sage_import_add.trigger({
        additionalScope: {
          ReqNum: (ReqNum == "0" ? null : ReqNum),
          DocNum: po,
          OrigDocNum: null,
          Messages: error_msg
        }
      });
      if (error_msg != "") {
        utils.showNotification({ title: "SAGE import success", description: "PO has been created on Sage: " + po, notificationType: "success" });
      } else {
        utils.showNotification({ title: "SAGE import warnings", description: "PO has been created on Sage: " + po + "   \n Warnings: " + (error_msg.length > 1000 ? error_msg.slice(0, 1000) + "..." : error_msg), notificationType: "warning", duration: 10 });
      }
    }
  } else {
      utils.showNotification({ title: "SAGE import warning", description: "PO has been created on Sage but PO # not provided.\n" + (error_msg != "" ? "Warnings: " + (error_msg.length > 1000 ? error_msg.slice(0, 1000) + "..." : error_msg) : ""), notificationType: "warning", duration: 10 });
  }
  import_file.clearValue();  
  sageOutput.clearValue();
}

isLoading.setValue(false);
/*
var json = null;
if(resultXml!='') {
  json = JSON.parse(resultXml);
  ReqNum = json.GRP1.O_REQNUM;
  Status = json.GRP1.O_STATUS;
}*/

/*

if(ReqNum>0) {
  utils.showNotification({ title: "SAGE import success", description: "ReqNum has been created on Sage: " + ReqNum, notificationType: "success" });
  // sage_import_add.trigger({
  //additionalScope: {
  //  ReqNum: ReqNum
  //}});
  import_file.clearValue();  
  sageOutput.clearValue();
} else if(Status>0) {
  utils.showNotification({ title: "SAGE import warnings", description: "Sage error: " + json.GRP1.O_MESSA, notificationType: "error", duration: 10 });
} else {
  utils.showNotification({ title: "SAGE import failed", description: "Sage errors: " + error_msg, notificationType: "error", duration: 10 });
}
*/