<App>
  <Include src="./functions.rsx" />
  <CustomAppTheme
    id="$appTheme"
    _migrated={true}
    automatic={[
      "#fde68a",
      "#eecff3",
      "#a7f3d0",
      "#bfdbfe",
      "#c7d2fe",
      "#fecaca",
      "#fcd6bb",
    ]}
    borderRadius="4px"
    canvas="#fbf9f9"
    danger="#dc2626"
    defaultFont={{ size: "12px", name: "montserrat" }}
    h1Font={{ size: "36px" }}
    h2Font={{ size: "28px" }}
    h3Font={{ size: "24px" }}
    h4Font={{ size: "18px" }}
    h5Font={{ size: "16px" }}
    h6Font={{ size: "14px" }}
    highlight="#fde68a"
    info="#3170f9"
    primary="#cc0000"
    secondary=""
    success="#059669"
    surfacePrimary="#ffffff"
    surfacePrimaryBorder=""
    surfaceSecondary="#ffffff"
    surfaceSecondaryBorder=""
    tertiary=""
    textDark="#272937"
    textLight="#ffffff"
    warning="#cd6f00"
  />
  <AppStyles id="$appStyles" css={include("./lib/$appStyles.css", "string")} />
  <Include src="./src/modalFrame1.rsx" />
  <Frame
    id="$main"
    _disclosedFields={{ array: [] }}
    enableFullBleed={false}
    isHiddenOnDesktop={false}
    isHiddenOnMobile={false}
    padding="8px 12px"
    paddingType="normal"
    sticky={false}
    style={{ ordered: [{ canvas: "rgb(251, 249, 249)" }] }}
    type="main"
  >
    <Module
      id="mainmenu1"
      margin="0"
      name="mainmenu"
      pageUuid="50d452ce-f68c-11ee-ac70-d7553e1d679c"
    />
    <Breadcrumbs
      id="breadcrumbs1"
      itemMode="static"
      marginType="normal"
      value="{{ retoolContext.appUuid }}"
    >
      <Option
        id="c9776"
        appTarget="eeabf8ca-8a30-11ef-8344-73807388da85"
        itemType="app"
        label="Home"
      >
        <Event
          id="a786c9f5"
          event="click"
          method="openApp"
          params={{
            ordered: [
              { uuid: "5e31d040-f0f1-11ee-9b9a-df41a952f1de" },
              {
                options: {
                  ordered: [
                    {
                      queryParams: [
                        { ordered: [{ key: "_embed" }, { value: "true" }] },
                      ],
                    },
                  ],
                },
              },
            ],
          }}
          pluginId=""
          type="util"
          waitMs="0"
          waitType="debounce"
        />
      </Option>
      <Option
        id="b1007"
        appTarget="149daae4-a16d-11ef-88d3-c77439a224de"
        itemType="app"
        label="Import Purchase Orders"
      />
    </Breadcrumbs>
    <Spacer id="spacer1" marginType="normal" />
    <Text
      id="text1"
      marginType="normal"
      value="## Import Purchase Orders"
      verticalAlign="center"
    />
    <ButtonGroup2
      id="buttonGroup2"
      alignment="right"
      hidden=""
      overflowPosition={1}
    >
      <ButtonGroup2-Button
        id="fdcf6"
        icon="bold/programming-cloud-download-alternate"
        iconPosition="left"
        styleVariant="outline"
        text="Download Template"
      >
        <Event
          id="0aeb7e96"
          event="click"
          method="openUrl"
          params={{
            ordered: [
              {
                url: "https://docs.google.com/spreadsheets/d/1Z1fuFJO4pBlbjciXTcxWd2h0dDjn-QHQBkFxKvV-B-c/edit?gid=0#gid=0",
              },
            ],
          }}
          pluginId=""
          type="util"
          waitMs="0"
          waitType="debounce"
        />
      </ButtonGroup2-Button>
    </ButtonGroup2>
    <Spacer id="spacer2" marginType="normal" />
    <Container
      id="container4"
      footerPadding="4px 12px"
      headerPadding="4px 12px"
      padding="12px"
      showBody={true}
      showHeader={true}
    >
      <Header>
        <Text
          id="containerTitle2"
          value="#### Import Purchase Orders"
          verticalAlign="center"
        />
      </Header>
      <View id="29ff7" viewKey="View 1">
        <FileDropzone
          id="import_file"
          _isUpgraded={true}
          accept="['xlsx', 'xls', 'csv', 'txt']"
          appendNewSelection={true}
          iconBefore="bold/programming-browser-search"
          label=""
          labelPosition="top"
          parseFiles={true}
          placeholder="Select or drag and drop"
          style={{
            ordered: [{ background: "surfacePrimary" }, { border: "primary" }],
          }}
        >
          <Event
            id="9adf3ac2"
            enabled="{{import_file.value != 0}}"
            event="parse"
            method="trigger"
            params={{
              ordered: [
                {
                  options: {
                    object: {
                      onSuccess: null,
                      onFailure: null,
                      additionalScope: null,
                    },
                  },
                },
              ],
            }}
            pluginId="Import_PO"
            type="datasource"
            waitMs="0"
            waitType="debounce"
          />
          <Event
            id="e283cd6a"
            event="parse"
            method="run"
            params={{
              ordered: [
                {
                  src: "if (!import_file.value || import_file.value.length === 0) {\n  supplierDropdown.clearValue(); \n  buyerDropdown.clearValue(); \n  orderSiteDropdown.clearValue(); \n  brandDropdown.clearValue(); \n\n  sageOutput.clearValue();\n\n  hasSetDefaults.setValue(false);\n}\n",
                },
              ],
            }}
            pluginId=""
            type="script"
            waitMs="0"
            waitType="debounce"
          />
          <Event
            id="14d4bf49"
            event="change"
            method="setValue"
            params={{ ordered: [{ value: "false" }] }}
            pluginId="hasSetDefaults"
            type="state"
            waitMs="0"
            waitType="debounce"
          />
        </FileDropzone>
      </View>
    </Container>
    <Spacer id="spacer4" marginType="normal" />
    <Include src="./src/collapsibleContainer2.rsx" />
    <Spacer id="spacer5" marginType="normal" />
    <Container
      id="container5"
      footerPadding="4px 12px"
      headerPadding="4px 12px"
      hoistFetching={true}
      padding="12px"
      showHeader={true}
    >
      <Header>
        <ToggleButton
          id="collapsibleToggle1"
          horizontalAlign="right"
          iconForFalse="bold/interface-arrows-button-down"
          iconForTrue="bold/interface-arrows-button-up"
          iconPosition="replace"
          style={{ ordered: [{ border: "primary" }] }}
          styleVariant="outline"
          text="{{ self.value ? 'Hide' : 'Show' }}"
          value="{{container5.showBody }}"
        >
          <Event
            id="adb27554"
            event="change"
            method="setShowBody"
            params={{ ordered: [{ showBody: "{{ self.value }}" }] }}
            pluginId="container5"
            type="widget"
            waitMs="0"
            waitType="debounce"
          />
        </ToggleButton>
        <Text
          id="containerTitle3"
          value="#### Imported Records"
          verticalAlign="center"
        />
      </Header>
      <View id="29ff7" viewKey="View 1">
        <TextInput
          id="textInput1"
          iconBefore="bold/interface-search"
          label=""
          labelPosition="top"
          placeholder="Search in the table"
        />
        <Table
          id="table1"
          cellSelection="none"
          clearChangesetOnSave={true}
          data="{{ sage_import_get.data }}"
          defaultSelectedRow={{ mode: "index", indexType: "display", index: 0 }}
          defaultSort={[
            { object: { columnId: "f7260", direction: "desc" } },
            { object: { columnId: "8ecc2", direction: "desc" } },
          ]}
          dynamicRowHeights={true}
          emptyMessage="No rows found"
          enableSaveActions={true}
          groupByColumns={{}}
          heightType="auto"
          hidden=""
          overflowType="pagination"
          primaryKeyColumnId="8ecc2"
          rowHeight="small"
          searchMode="caseInsensitive"
          searchTerm="{{textInput1.value}}"
          showBorder={true}
          showFooter={true}
          showHeader={true}
          style={{ borderRadius: "10px" }}
          templatePageSize="20"
        >
          <Column
            id="8ecc2"
            alignment="left"
            editable="false"
            format="link"
            formatOptions={{ showUnderline: "hover", underlineStyle: "solid" }}
            groupAggregationMode="none"
            label="Import Number"
            placeholder="Enter value"
            position="center"
            referenceId="importNumber"
            size={132.5}
            statusIndicatorOptions={{
              manualData: [
                {
                  ordered: [
                    { showWhen: "true" },
                    { label: "" },
                    {
                      icon: '{{ /*sage_logs.data.some(e => e.Contents.Key.endsWith(currentSourceRow.ReqNum + ".tra"))*/ currentSourceRow.Messages != null ?  "/icon:bold/interface-edit-view" : "" }}',
                    },
                  ],
                },
              ],
            }}
            summaryAggregationMode="none"
            valueOverride="{{ 'AOWS'+currentSourceRow.ID }}"
          >
            <Event
              id="571cb1ee"
              enabled="{{ currentSourceRow.Messages }}"
              event="clickCell"
              method="run"
              params={{
                ordered: [
                  {
                    src: '/*const keyFile = sage_logs.data.find(e => e.Contents.Key.endsWith(currentSourceRow.ReqNum + ".tra"));\n\nif (keyFile) {\n  get_sage_log.trigger({\n    additionalScope: {\n      fileKey: keyFile.Contents.Key\n    },\n    onSuccess: function (data) {\n      modalFrame1.show();\n    }\n  });  \n}*/\nawait currentMessage.setValue(currentSourceRow.Messages);\nmodalFrame1.show();\n',
                  },
                ],
              }}
              pluginId=""
              type="script"
              waitMs="0"
              waitType="debounce"
            />
          </Column>
          <Column
            id="61b31"
            alignment="left"
            format="link"
            formatOptions={{ showUnderline: "hover", underlineStyle: "solid" }}
            groupAggregationMode="none"
            key="DocNum"
            label="PO Number"
            placeholder="Enter value"
            position="center"
            referenceId="poNumber"
            size={128.96875}
            statusIndicatorOptions={{
              manualData: [
                {
                  ordered: [
                    { showWhen: "{{item}}" },
                    { label: "" },
                    { icon: "bold/interface-link-square-alternate" },
                    { color: "" },
                  ],
                },
              ],
            }}
            summaryAggregationMode="none"
          >
            <Event
              id="f15b0130"
              event="clickCell"
              method="openUrl"
              params={{
                ordered: [
                  {
                    url: 'http://{{ urlparams.href.startsWith("https://admin-uat.") ? "v12uat" : "prodsage" }}:8124/syracuse-main/html/main.html?url=%2Ftrans%2Fx3%2Ferp%2FPRODV12%2F%24sessions%3Ff%3DGESPOH%2F2%2F%2FM%2F{{ item }}',
                  },
                ],
              }}
              pluginId=""
              type="util"
              waitMs="0"
              waitType="debounce"
            />
          </Column>
          <Column
            id="ac1ca"
            alignment="left"
            editableOptions={{ showStepper: true }}
            format="string"
            formatOptions={{ showSeparators: true, notation: "standard" }}
            groupAggregationMode="sum"
            key="ReqNum"
            label="Req Number"
            placeholder="Enter value"
            position="center"
            referenceId="reqNumber"
            size={100}
            summaryAggregationMode="none"
            valueOverride={'{{ item == "0" ? "" : item }}'}
          />
          <Column
            id="07509"
            alignment="left"
            cellTooltipMode="overflow"
            format="multilineString"
            groupAggregationMode="none"
            key="Messages"
            label="Messages"
            placeholder="Enter value"
            position="center"
            size={421}
            summaryAggregationMode="none"
            valueOverride={
              '{{ item == null || item.split("\\n").length < 5 ? item : item.split("\\n").slice(0, 5).join("\\n") + "\\n..." }}'
            }
          />
          <Column
            id="237a3"
            alignment="left"
            format="datetime"
            groupAggregationMode="none"
            key="Date"
            label="Submission Time"
            placeholder="Enter value"
            position="center"
            referenceId="Submission Time"
            size={198.0625}
            summaryAggregationMode="none"
          />
          <Column
            id="042e6"
            alignment="left"
            format="string"
            groupAggregationMode="none"
            key="User"
            label="User"
            placeholder="Enter value"
            position="center"
            size={134.265625}
            summaryAggregationMode="none"
          />
          <Column
            id="05bfb"
            alignment="right"
            editableOptions={{ showStepper: true }}
            format="link"
            formatOptions={{ showUnderline: "hover", underlineStyle: "solid" }}
            groupAggregationMode="sum"
            key="ReqNum"
            placeholder="Enter value"
            position="center"
            size={114.203125}
            statusIndicatorOptions={{
              manualData: [
                {
                  ordered: [
                    { showWhen: '{{ item != "" }}' },
                    { label: "" },
                    { icon: "bold/interface-download-button-2" },
                    { color: "" },
                  ],
                },
              ],
            }}
            summaryAggregationMode="none"
            valueOverride={
              '{{ sage_logs.data.some(e => e.Contents.Key.endsWith(currentSourceRow.ReqNum + ".tra")) ? "Download" : "" }}'
            }
          >
            <Event
              id="1df8c36d"
              event="clickCell"
              method="run"
              params={{
                ordered: [
                  {
                    src: 'const keyFile = sage_logs.data.find(e => e.Contents.Key.endsWith(currentSourceRow.ReqNum + ".tra"));\n\nif (keyFile) {\n  download_sage_log.trigger({\n    additionalScope: {\n      fileKey: keyFile.Contents.Key\n    }\n  });  \n}\n',
                  },
                ],
              }}
              pluginId=""
              type="script"
              waitMs="0"
              waitType="debounce"
            />
          </Column>
          <ToolbarButton
            id="1a"
            icon="bold/interface-text-formatting-filter-2"
            label="Filter"
            type="filter"
          />
          <ToolbarButton
            id="ba60e"
            icon="bold/interface-arrows-round-left"
            label="Refresh"
            type="custom"
          >
            <Event
              id="ee01ad21"
              event="clickToolbar"
              method="refresh"
              pluginId="table1"
              type="widget"
              waitMs="0"
              waitType="debounce"
            />
          </ToolbarButton>
        </Table>
      </View>
    </Container>
  </Frame>
</App>
