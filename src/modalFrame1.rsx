<ModalFrame
  id="modalFrame1"
  footerPadding="8px 12px"
  headerPadding="8px 12px"
  hidden={true}
  hideOnEscape={true}
  isHiddenOnMobile={true}
  overlayInteraction={true}
  padding="8px 12px"
  showFooter={true}
  showHeader={true}
  showOverlay={true}
>
  <Header>
    <Text id="modalTitle1" value="### SAGE Import Log" verticalAlign="center" />
    <Button
      id="modalCloseButton1"
      ariaLabel="Close"
      horizontalAlign="right"
      iconBefore="bold/interface-delete-1"
      style={{ ordered: [{ border: "transparent" }] }}
      styleVariant="outline"
    >
      <Event
        id="241bd219"
        event="click"
        method="setHidden"
        params={{ ordered: [{ hidden: true }] }}
        pluginId="modalFrame1"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
  </Header>
  <Body>
    <Text
      id="text3"
      hidden="true"
      value={
        'Log Created: **{{ moment(get_sage_log.data.LastModified).format("ddd MM/DD/YYYY h:mm A") }}**'
      }
      verticalAlign="center"
    />
    <Spacer id="spacer7" />
    <TextArea
      id="textArea1"
      autoResize={true}
      hideLabel={true}
      label="Log "
      labelPosition="top"
      margin="0"
      minLines={2}
      placeholder="Enter value"
      readOnly="true"
      value="{{ currentMessage.value /*get_sage_log.data.IsBase64 ?  atob(get_sage_log.data.Body) : get_sage_log.data.Body*/ }}"
    />
  </Body>
  <Footer>
    <Button
      id="button1"
      style={{ ordered: [] }}
      styleVariant="outline"
      text="Close"
    >
      <Event
        id="ef7f05b6"
        event="click"
        method="hide"
        params={{ ordered: [] }}
        pluginId="modalFrame1"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
  </Footer>
</ModalFrame>
