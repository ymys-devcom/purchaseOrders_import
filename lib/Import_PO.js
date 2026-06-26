if (!import_file.value || import_file.value.length === 0) {
  text2.setValue("⚠ Please upload a file first.");
  text2.setHidden(false);

  setTimeout(() => {
    text2.setHidden();
  }, 5000);
}

const isNewFile = !hasSetDefaults.value;

let fileType = import_file.value.length > 0 ? import_file.value[0].type : null;
let rows = null;

hasSetDefaults.setValue(false);

if (fileType === "text/csv") {
  rows = import_file.parsedValue[0];
} else if (
  fileType === "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet" ||
  fileType === "application/vnd.ms-excel"
) {
  rows = import_file.parsedValue[0].Sheet1;
} else if (fileType === "text/plain") {
  rows = import_file.parsedValue[0];
}

const missingData = rows == null || rows.some(row => {
  return !row.ItemCode || !row.Quantity;
});

if (missingData) {
  utils.showNotification({
    title: "Error",
    description: "One or more rows in the spreadsheet have blank ItemCode or Quantity.",
    notificationType: "error",
    duration: 4.5
  });
  return;
}

/* --- DEFAULTING LOGIC DISABLED ---
if (isNewFile) {
  const allSites = rows.map(r => r.Site).filter(Boolean);
  const allSuppliers = rows.map(r => r.SupplierID).filter(Boolean);
  const allBrands = rows.map(r => r.Brand).filter(val => val !== null && val !== undefined);
  const allBuyers = rows.map(r => r.Buyer).filter(Boolean);

  function getUniqueIfAllSame(arr) {
    const unique = [...new Set(arr)];
    return unique.length === 1 ? unique[0] : null;
  }

  const siteVal = getUniqueIfAllSame(allSites);
  const supplierVal = getUniqueIfAllSame(allSuppliers);
  const rawBrandVal = getUniqueIfAllSame(allBrands);
  const buyerName = getUniqueIfAllSame(allBuyers); 

  const buyerIndex = buyerDropdown.labels.indexOf(buyerName);

  const brandVal = rawBrandVal !== null ? Number(rawBrandVal) : null;

  let defaultedCount = 0;

  if (siteVal) {
    if (orderSiteDropdown.value !== siteVal) orderSiteDropdown.setValue(siteVal);
    defaultedCount++;
  } else {
    orderSiteDropdown.clearValue();
  }
  
  if (supplierVal) {
    if (supplierDropdown.value !== supplierVal) supplierDropdown.setValue(supplierVal);
    defaultedCount++;
  } else {
    supplierDropdown.clearValue();
  }
  
  if (brandVal !== null) {
    if (brandDropdown.value !== brandVal) brandDropdown.setValue(brandVal);
    defaultedCount++;
  } else {
    brandDropdown.clearValue();
  }

  if (buyerIndex !== -1) {
    const buyerVal = buyerDropdown.values[buyerIndex];
    if (buyerDropdown.value !== buyerVal) buyerDropdown.setValue(buyerVal);
    defaultedCount++;
  } else {
    buyerDropdown.clearValue();
  }

  hasSetDefaults.setValue(true);

  if (defaultedCount === 4) {
    Import_PO.trigger();
  }
}
--- END DEFAULTING LOGIC --- */

const supplier = supplierDropdown.value;
const site     = orderSiteDropdown.value;
const brand    = brandDropdown.value;
const buyer    = buyerDropdown.value;

let output = `E,${supplier},${site},${brand},${buyer}~`;

rows.forEach(row => {
  output += `L,${row.ItemCode},${row.Quantity},~`;
});

if (output.endsWith("~")) {
  output = output.slice(0, -1);
}

sageOutput.setValue(output);

const isMissingField = !supplierDropdown.value || !buyerDropdown.value || !orderSiteDropdown.value || !brandDropdown.value;

if (isMissingField) {
  text2.setValue("⚠ All fields need to be selected.");
  text2.setHidden(false);

  setTimeout(() => {
    text2.setHidden();
  }, 5000); 
}