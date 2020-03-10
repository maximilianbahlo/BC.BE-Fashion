page 5407582 "Webshop Documents"
{
    // BE.Commerce

    Caption = 'Webshop Documents';
    CardPageID = "Webshop Document";
    PageType = List;
    SourceTable = "Webshop Document Header";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; "No.")
                {
                }
                field(webshopChannel; webshopChannel)
                {
                }
                field("Import Date"; "Import Date")
                {
                }
                field("Import Time"; "Import Time")
                {
                }
                field("Event No."; "Event No.")
                {
                }
                field("Has Error"; "Has Error")
                {
                }
                field("Error Text"; "Error Text")
                {
                }
                field(Skip; Skip)
                {
                }
                field("Document Type"; "Document Type")
                {
                }
                field(orderId; orderId)
                {
                }
                field("Document No."; "Document No.")
                {
                    Visible = false;
                }
                field("Order Time"; "Order Time")
                {
                }
                field("Test Order"; "Test Order")
                {
                }
                field("registered Customer"; "registered Customer")
                {
                }
                field("Sub Total"; "Sub Total")
                {
                }
                field("VAT Amount"; "VAT Amount")
                {
                }
                field("Shipping Cost"; "Shipping Cost")
                {
                }
                field("Total Amount"; "Total Amount")
                {
                }
                field(orderType; orderType)
                {
                }
                field(orderDate; orderDate)
                {
                }
                field(subtotal; subtotal)
                {
                }
                field(tax; tax)
                {
                }
                field(shippingCosts; shippingCosts)
                {
                }
                field(totalAmount; totalAmount)
                {
                }
                field(currency; currency)
                {
                }
                field(customerComment; customerComment)
                {
                }
                field(customerNo; customerNo)
                {
                }
                field(contactNo; contactNo)
                {
                }
                field(salutation; salutation)
                {
                }
                field(title; title)
                {
                }
                field(name; name)
                {
                }
                field(name2; name2)
                {
                }
                field(street; street)
                {
                }
                field(housenumber; housenumber)
                {
                }
                field(addressSecondLine; addressSecondLine)
                {
                }
                field(zip; zip)
                {
                }
                field(city; city)
                {
                }
                field(iso_country; iso_country)
                {
                }
                field(state; state)
                {
                }
                field("salutation (Shipping)"; "salutation (Shipping)")
                {
                }
                field("title (Shipping)"; "title (Shipping)")
                {
                }
                field("name (Shipping)"; "name (Shipping)")
                {
                }
                field("name2 (Shipping)"; "name2 (Shipping)")
                {
                }
                field("street (Shipping)"; "street (Shipping)")
                {
                }
                field("housenumber (Shipping)"; "housenumber (Shipping)")
                {
                }
                field("addressSecondLine (Shipping)"; "addressSecondLine (Shipping)")
                {
                }
                field("zip (Shipping)"; "zip (Shipping)")
                {
                }
                field("city (Shipping)"; "city (Shipping)")
                {
                }
                field("iso_country (Shipping)"; "iso_country (Shipping)")
                {
                }
                field(shippingMethodId; shippingMethodId)
                {
                }
                field(paymentMethodId; paymentMethodId)
                {
                }
                field(language; language)
                {
                }
                field("state (Shipping)"; "state (Shipping)")
                {
                }
                field(transactionId; transactionId)
                {
                }
                field("phone (Shipping)"; "phone (Shipping)")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079292; Links)
            {
                Visible = false;
            }
            systempart(Control5079291; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(processing)
        {
            group(Functions)
            {
                Caption = 'Functions';
                action("&Create Sales Order")
                {
                    Caption = '&Create Document';
                    Image = CreateDocument;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        WebshopDocumentImportMgt_LC: Codeunit "Webshop Document Import Mgt.";
                    begin
                        Clear(WebshopDocumentImportMgt_LC);
                        WebshopDocumentImportMgt_LC.ImportWebshopDocument(Rec);
                    end;
                }
                action("&Marked Create Sales Order")
                {
                    Caption = '&Marked Create Document';
                    Image = CreateDocument;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        WebshopDocumentHeader_LT: Record "Webshop Document Header";
                        WebshopDocumentImportMgt_LC: Codeunit "Webshop Document Import Mgt.";
                    begin
                        Clear(WebshopDocumentImportMgt_LC);
                        CurrPage.SetSelectionFilter(WebshopDocumentHeader_LT);
                        WebshopDocumentImportMgt_LC.BatchImportWebshopDocument(WebshopDocumentHeader_LT, true);
                    end;
                }
                action("Export XML")
                {
                    Caption = 'Export XML';
                    Image = XMLFile;

                    trigger OnAction()
                    var
                        WebshopOrderImport_LX: XMLport "Webshop Order Import";
                    begin
                        Clear(WebshopOrderImport_LX);
                        WebshopOrderImport_LX.SetTableView(Rec);
                        WebshopOrderImport_LX.Run();
                    end;
                }
                action(Action50001)
                {
                    Caption = 'Export XML';
                    Image = XMLFile;

                    trigger OnAction()
                    var
                        WebshopReturnImport_LX: XMLport "Webshop Return Import";
                    begin
                        Clear(WebshopReturnImport_LX);
                        WebshopReturnImport_LX.SetTableView(Rec);
                        WebshopReturnImport_LX.Run();
                    end;
                }
                action("Archive Order")
                {
                    Caption = 'Archive Order';
                    Image = Archive;

                    trigger OnAction()
                    var
                        WebshopDocumentImportMgt_LC: Codeunit "Webshop Document Import Mgt.";
                    begin
                        Clear(WebshopDocumentImportMgt_LC);
                        WebshopDocumentImportMgt_LC.ManuallyArchiveWebshopDocument(Rec);
                    end;
                }
            }
        }
    }
}

