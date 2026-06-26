<Container
  id="collapsibleContainer2"
  footerPadding="4px 12px"
  headerPadding="4px 12px"
  hoistFetching={true}
  padding="12px"
  showBody={true}
  showHeader={true}
>
  <Header>
    <Text
      id="collapsibleTitle1"
      style={{ ordered: [] }}
      value="#### Order Info"
      verticalAlign="center"
    />
    <ButtonGroup2 id="buttonGroup3" hidden="" overflowPosition={3}>
      <ButtonGroup2-Button
        id="ad4dc"
        disabled="{{ 
  !(import_file.value && import_file.value.length > 0) || 
  !supplierDropdown.value || 
  !buyerDropdown.value || 
  !orderSiteDropdown.value || 
  !brandDropdown.value 
}}"
        icon="bold/interface-download-button-2"
        iconPosition="left"
        styleVariant="outline"
        text="Download"
      >
        <Event
          id="858b90d6"
          event="click"
          method="run"
          params={{
            ordered: [
              {
                src: 'utils.downloadFile(sageOutput.value, moment().format("YYMMDDHHmm") +  "SAGE_POImport", null);\n',
              },
            ],
          }}
          pluginId=""
          type="script"
          waitMs="0"
          waitType="debounce"
        />
      </ButtonGroup2-Button>
      <ButtonGroup2-Button
        id="faa13"
        disabled="{{ 
  !(import_file.value && import_file.value.length > 0) || 
  !supplierDropdown.value || 
  !buyerDropdown.value || 
  !orderSiteDropdown.value || 
  !brandDropdown.value 
}}"
        icon="line/interface-align-front"
        iconPosition="left"
        styleVariant="outline"
        text="Copy to Clipboard"
      >
        <Event
          id="79498f3d"
          event="click"
          method="copyToClipboard"
          params={{ ordered: [{ value: "{{sageOutput.value}}" }] }}
          pluginId=""
          type="util"
          waitMs="0"
          waitType="debounce"
        />
      </ButtonGroup2-Button>
      <ButtonGroup2-Button
        id="9c37a"
        disabled="{{ isLoading.value || 
  !(import_file.value && import_file.value.length > 0) || 
  !supplierDropdown.value || 
  !buyerDropdown.value || 
  !orderSiteDropdown.value || 
  !brandDropdown.value 
}}"
        icon={
          '{{ isLoading.value ? "/icon:bold/interface-page-controller-loading-half" : "/icon:bold/mail-send-forward-email" }} '
        }
        iconPosition="left"
        styleVariant="solid"
        text="Send to Sage"
      >
        <Event
          id="f92f965c"
          event="click"
          method="run"
          params={{ ordered: [{ src: "send_to_sage.trigger();" }] }}
          pluginId=""
          type="script"
          waitMs="0"
          waitType="debounce"
        />
        <Event
          id="b0189bf0"
          event="click"
          method="setValue"
          params={{ ordered: [{ value: "true" }] }}
          pluginId="isLoading"
          type="state"
          waitMs="0"
          waitType="debounce"
        />
      </ButtonGroup2-Button>
    </ButtonGroup2>
  </Header>
  <View id="38431" viewKey="View 1">
    <Spacer id="spacer6" marginType="normal" />
    <Select
      id="orderSiteDropdown"
      captionByIndex=""
      colorByIndex=""
      data=""
      disabledByIndex=""
      emptyMessage="No options"
      fallbackTextByIndex=""
      hiddenByIndex=""
      hideLabel={false}
      iconByIndex=""
      imageByIndex=""
      itemMode="static"
      label="Order Site"
      labels=""
      labelWidth="90"
      labelWidthUnit="px"
      overlayMaxHeight={375}
      placeholder="Select the Order Site"
      showSelectionIndicator={true}
      tooltipByIndex=""
      values=""
    >
      <Option
        id="9c949"
        disabled={false}
        hidden={false}
        label="OH01"
        value="OH01"
      />
      <Option
        id="ce5b2"
        disabled={false}
        hidden={false}
        label="UT01"
        value="UT01"
      />
      <Event
        id="cab98f41"
        event="change"
        method="trigger"
        params={{ ordered: [] }}
        pluginId="Import_PO"
        type="datasource"
        waitMs="0"
        waitType="debounce"
      />
    </Select>
    <Select
      id="supplierDropdown"
      captionByIndex=""
      data="{{ getSupplier.data }}"
      disabledByIndex=""
      emptyMessage="No options"
      fallbackTextByIndex=""
      hiddenByIndex=""
      hideLabel={false}
      iconByIndex=""
      label="Supplier"
      labels="{{ item.SageCode }} - {{ item.SageDescription }}"
      labelWidth="90

"
      labelWidthUnit="px"
      overlayMaxHeight={375}
      placeholder="Select a Supplier"
      showSelectionIndicator={true}
      tooltipByIndex=""
      value=""
      values="{{ item.SageCode }}"
    >
      <Event
        id="d9bbd1ee"
        event="change"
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
    </Select>
    <Select
      id="buyerDropdown"
      captionByIndex=""
      data="{{ getBuyer.data }}"
      emptyMessage="No options"
      hideLabel={false}
      label="Buyer"
      labels="{{ item.SageDescription }}"
      labelWidth="90"
      labelWidthUnit="px"
      overlayMaxHeight={375}
      placeholder="Select a Buyer"
      showSelectionIndicator={true}
      values="{{ item.SageCode }}"
    >
      <Event
        id="7175177a"
        event="change"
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
    </Select>
    <Select
      id="brandDropdown"
      captionByIndex=""
      colorByIndex=""
      data=""
      disabledByIndex=""
      emptyMessage="No options"
      fallbackTextByIndex=""
      hiddenByIndex=""
      hideLabel={false}
      iconByIndex=""
      imageByIndex=""
      itemMode="static"
      label="Brand"
      labels=""
      labelWidth="90"
      labelWidthUnit="px"
      overlayMaxHeight={375}
      placeholder="Select the Brand"
      showSelectionIndicator={true}
      tooltipByIndex=""
      values=""
    >
      <Option
        id="a68e1"
        disabled={false}
        hidden={false}
        label="PYR"
        value="1"
      />
      <Option id="8a0c9" disabled={false} hidden={false} label="AV" value="2" />
      <Option
        id="a828c"
        disabled={false}
        hidden={false}
        label="AGD"
        value="3"
      />
      <Event
        id="ed132c5a"
        event="change"
        method="trigger"
        params={{ ordered: [] }}
        pluginId="Import_PO"
        type="datasource"
        waitMs="0"
        waitType="debounce"
      />
    </Select>
    <Text
      id="text2"
      hidden="true"
      style={{
        ordered: [
          { color: "primary" },
          { fontSize: "labelEmphasizedFont" },
          { fontWeight: "labelEmphasizedFont" },
          { fontFamily: "labelEmphasizedFont" },
        ],
      }}
      verticalAlign="center"
    />
    <Text
      id="containerTitle1"
      value="#### Sage X3 format"
      verticalAlign="center"
    />
    <TextArea
      id="sageOutput"
      autoResize={true}
      disabled="true"
      label=""
      labelPosition="top"
      minLines={2}
      placeholder="Import file to see this field"
    />
  </View>
</Container>
