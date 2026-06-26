<GlobalFunctions>
  <JavascriptQuery
    id="Import_PO"
    errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
    isMultiplayerEdited={false}
    notificationDuration={4.5}
    query={include("./lib/Import_PO.js", "string")}
    resourceName="JavascriptQuery"
    showFailureToaster={false}
    showSuccessToaster={false}
    transformer="// Query results are available as the `data` variable
return data"
    workflowActionType={null}
    workflowBlockUuid={null}
    workflowRunId={null}
  />
  <RESTQuery
    id="send_to_sage"
    body={
      '<soapenv:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:wss="http://www.adonix.com/WSS">\n<soapenv:Header/>\n<soapenv:Body>\n<wss:run soapenv:encodingStyle="http://schemas.xmlsoap.org/soap/encoding/">\n<callContext xsi:type="wss:CAdxCallContext">\n<codeLang xsi:type="xsd:string">ENG</codeLang>\n<poolAlias xsi:type="xsd:string">{{configPoolAlias}}</poolAlias>\n<poolId xsi:type="xsd:string"></poolId>\n<requestConfig xsi:type="xsd:string">\n<![CDATA[adxwss.optreturn=JSON&adxwss.beautify=true&adxwss.trace.on=off]]>\n</requestConfig>\n</callContext>\n<publicName xsi:type="xsd:string">AOWSIMPORT</publicName>\n<inputXml xsi:type="xsd:string"><![CDATA[{\n"GRP1": {\n"I_MODIMP": "{{i_modimp}}",\n"I_AOWSTA": "YES",\n"I_EXEC": "REALTIME",\n"I_RECORDSEP": "~",\n"I_FILE": "{{i_file}}"\n}}]]>\n</inputXml>\n</wss:run>\n</soapenv:Body>\n</soapenv:Envelope>'
    }
    bodyType="raw"
    headers={
      '[{"key":"soapAction","value":"#POST"},{"key":"Authorization","value":"Basic V1M6aHFyTHgyNDc="},{"key":"Content-Type","value":"application/xml"}]'
    }
    importedQueryInputs={{
      configPoolAlias: "{{retoolContext.configVars.poolAliasAOWS}}",
      i_modimp: "ZZPOHPW",
      i_file:
        "{{ sageOutput.value.replace(/\\r\\n$|\\n$/, '').replace(/\\r\\n|\\n/g, '~')+'END~END' }}",
    }}
    isImported={true}
    notificationDuration={4.5}
    playgroundQueryName="sage_AOWSIMPORT"
    playgroundQueryUuid="25cc6d62-2d4d-41e9-b564-f68f4738d9d4"
    query="CAdxWebServiceXmlCC?wsdl"
    queryFailureConditions={'[{"condition":"","message":""}]'}
    resourceDisplayName="Sage X3"
    resourceName="998e6daa-1367-41a2-8faf-e9157300993a"
    retoolVersion="3.114.13"
    runWhenModelUpdates={false}
    showLatestVersionUpdatedWarning={true}
    showSuccessToaster={false}
    type="POST"
  >
    <Event
      id="25ad98a9"
      enabled="false"
      event="success"
      method="run"
      params={{
        map: {
          src: 'const parser = new XMLParser();\nconst xml = parser.parse(send_to_sage.data.rawXml);\n\nconst resultXml = xml["soapenv:Envelope"]["soapenv:Body"]["wss:runResponse"].runReturn.resultXml;\n\nvar json;\nvar ReqNum = 0;\nvar Status = 0;\nif(resultXml!=\'\') {\n  json = JSON.parse(resultXml);\n  ReqNum = json.GRP1.O_REQNUM;\n  Status = json.GRP1.O_STATUS;\n}\n\nconst multiRef = xml["soapenv:Envelope"]["soapenv:Body"].multiRef;\n\nvar error_msg = \'\';\nif(multiRef) {\n  if(multiRef.length>0) {\n    for(i=0;i<multiRef.length;i++) {\n      error_msg +=   \n  multiRef[i].message+" | ";\n    }\n  } else {\n    error_msg = multiRef.message;\n  }\n}\n\nif(ReqNum>0) {\n  utils.showNotification({ title: "SAGE import success", description: "ReqNum has been created on Sage: " + ReqNum, notificationType: "success", duration: 10 });\n  sage_import_add.trigger({\n  additionalScope: {\n    ReqNum: ReqNum,\n    OrigDocNum: null\n}});\n  import_file.clearValue();  \n  sageOutput.clearValue();\n} else if(Status>0) {\n  utils.showNotification({ title: "SAGE import failed", description: "Sage error: " + json.GRP1.O_MESSA, notificationType: "error", duration: 10 });\n} else {\n  utils.showNotification({ title: "SAGE import failed", description: "Sage errors: " + error_msg, notificationType: "error", duration: 10 });\n}\n',
        },
      }}
      pluginId=""
      type="script"
      waitMs="0"
      waitType="debounce"
    />
    <Event
      id="9ac97666"
      event="success"
      method="trigger"
      params={{}}
      pluginId="process_sage_output"
      type="datasource"
      waitMs="0"
      waitType="debounce"
    />
  </RESTQuery>
  <SqlQueryUnified
    id="sage_import_add"
    importedQueryInputs={{
      SageMode: "ZZPOHPWR",
      ReqNum: "{{ ReqNum }}",
      DocNum: "{{ DocNum }}",
      Messages: "{{ Messages }}",
      User: "{{ current_user.fullName }}",
      OrigDocNum: "{{OrigDocNum}}",
    }}
    isImported={true}
    notificationDuration={4.5}
    playgroundQueryName="sage_import_add"
    playgroundQueryUuid="a0a035ab-0712-463e-9ef8-8645ee4c495e"
    query={include("./lib/sage_import_add.sql", "string")}
    resourceDisplayName="PYR_Database"
    resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
    runWhenModelUpdates={false}
    showLatestVersionUpdatedWarning={true}
    showSuccessToaster={false}
    warningCodes={[]}
  >
    <Event
      id="50da33d0"
      event="success"
      method="trigger"
      params={{
        map: {
          options: { onSuccess: null, onFailure: null, additionalScope: null },
        },
      }}
      pluginId="sage_import_get"
      type="datasource"
      waitMs="0"
      waitType="debounce"
    />
  </SqlQueryUnified>
  <SqlQueryUnified
    id="sage_import_get"
    importedQueryInputs={{ ordered: [{ SageMode: "ZZPOHPWR" }] }}
    isImported={true}
    notificationDuration={4.5}
    playgroundQueryName="sage_import_get"
    playgroundQueryUuid="3366853f-2a6c-4cd8-8401-113087d61639"
    query={include("./lib/sage_import_get.sql", "string")}
    resourceDisplayName="PYR_Database"
    resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
    retoolVersion="3.114.13"
    showLatestVersionUpdatedWarning={true}
    showSuccessToaster={false}
    warningCodes={[]}
  >
    <Event
      id="368939d1"
      event="success"
      method="trigger"
      params={{ ordered: [] }}
      pluginId="sage_logs"
      type="datasource"
      waitMs="0"
      waitType="debounce"
    />
  </SqlQueryUnified>
  <SqlQueryUnified
    id="getSupplier"
    isImported={true}
    notificationDuration={4.5}
    playgroundQueryName="lookup_suppliers_get"
    playgroundQueryUuid="1c755930-2ed5-49f1-b79a-b5539af352bf"
    query={include("./lib/getSupplier.sql", "string")}
    resourceDisplayName="PYR_Database"
    resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
    showSuccessToaster={false}
    warningCodes={[]}
  />
  <SqlQueryUnified
    id="getBuyer"
    isImported={true}
    notificationDuration={4.5}
    playgroundQueryName="lookup_buyers_get"
    playgroundQueryUuid="12f477f7-174c-4491-840f-43a14fc62124"
    query={include("./lib/getBuyer.sql", "string")}
    resourceDisplayName="PYR_Database"
    resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
    retoolVersion="3.33.7"
    showSuccessToaster={false}
    warningCodes={[]}
  />
  <State id="hasSetDefaults" value="false" />
  <S3Query
    id="sage_logs"
    enableTransformer={true}
    resourceDisplayName="s3-sage-logs"
    resourceName="63ce6871-ce38-43ff-a0ed-f65a3277c966"
    resourceTypeOverride=""
    runWhenModelUpdates={false}
    showSuccessToaster={false}
    transformer={
      'return formatDataAsArray(data).filter(e => e.Contents.Key.endsWith(".tra"))'
    }
  />
  <S3Query
    id="download_sage_log"
    actionType="download"
    fileKey="{{ fileKey }}"
    resourceDisplayName="s3-sage-logs"
    resourceName="63ce6871-ce38-43ff-a0ed-f65a3277c966"
    resourceTypeOverride=""
    runWhenModelUpdates={false}
    showSuccessToaster={false}
    transformer=""
  />
  <S3Query
    id="get_sage_log"
    actionType="read"
    fileKey="{{ fileKey }}"
    isMultiplayerEdited={false}
    resourceDisplayName="s3-sage-logs"
    resourceName="63ce6871-ce38-43ff-a0ed-f65a3277c966"
    resourceTypeOverride=""
    runWhenModelUpdates={false}
    showSuccessToaster={false}
    transformer=""
  />
  <JavascriptQuery
    id="process_sage_output"
    isMultiplayerEdited={false}
    notificationDuration={4.5}
    query={include("./lib/process_sage_output.js", "string")}
    resourceName="JavascriptQuery"
    showSuccessToaster={false}
  >
    <Event
      id="c5e6c021"
      event="failure"
      method="setValue"
      params={{ map: { value: "false" } }}
      pluginId="isLoading"
      type="state"
      waitMs="0"
      waitType="debounce"
    />
  </JavascriptQuery>
  <State id="currentMessage" value="null" />
  <State id="isLoading" value="false" />
</GlobalFunctions>
