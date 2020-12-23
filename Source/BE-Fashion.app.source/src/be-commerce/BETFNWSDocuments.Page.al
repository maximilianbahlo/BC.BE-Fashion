/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
page 5407582 "BET FN WS Documents"
{
    // [be-commerce]

    ApplicationArea = All;
    Caption = 'Webshop Documents';
    CardPageID = "BET FN WS Document";
    PageType = List;
    SourceTable = "BET FN WS Document Header";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; "No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field(webshopChannel; webshopChannel)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the webshopChannel.';
                }
                field("Import Date"; "Import Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Import Date.';
                }
                field("Import Time"; "Import Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Import Time.';
                }
                field("Event No."; "Event No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Event No.';
                }
                field("Has Error"; "Has Error")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the document has an error.';
                }
                field("Error Text"; "Error Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Error Text.';
                }
                field(Skip; Skip)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Skipped.';
                }
                field("Document Type"; "Document Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Type.';
                }
                field(orderId; orderId)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the orderId.';
                }
                field("Document No."; "Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                    Visible = false;
                }
                field("Order Time"; "Order Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Time.';
                }
                field("Test Order"; "Test Order")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Test Order.';
                }
                field("registered Customer"; "registered Customer")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the registered Customer.';
                }
                field("Sub Total"; "Sub Total")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sub Total.';
                }
                field("VAT Amount"; "VAT Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the VAT Amount.';
                }
                field("Shipping Cost"; "Shipping Cost")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Cost.';
                }
                field("Total Amount"; "Total Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Total Amount.';
                }
                field(orderType; orderType)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the orderType.';
                }
                field(orderDate; orderDate)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the orderDate.';
                }
                field(subtotal; subtotal)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the subtotal.';
                }
                field(tax; tax)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the tax.';
                }
                field(shippingCosts; shippingCosts)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the shippingCosts.';
                }
                field(totalAmount; totalAmount)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the totalAmount.';
                }
                field(currency; currency)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the currency.';
                }
                field(customerComment; customerComment)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the customerComment.';
                }
                field(customerNo; customerNo)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the customerNo.';
                }
                field(contactNo; contactNo)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the contactNo.';
                }
                field(salutation; salutation)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the salutation.';
                }
                field(title; title)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the title.';
                }
                field(name; name)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the name.';
                }
                field(name2; name2)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the name2.';
                }
                field(street; street)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the street.';
                }
                field(housenumber; housenumber)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the housenumber.';
                }
                field(addressSecondLine; addressSecondLine)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the addressSecondLine.';
                }
                field(zip; zip)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the zip.';
                }
                field(city; city)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the city.';
                }
                field(iso_country; iso_country)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the iso_country.';
                }
                field(state; state)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the state.';
                }
                field("salutation (Shipping)"; "salutation (Shipping)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the salutation (Shipping).';
                }
                field("title (Shipping)"; "title (Shipping)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the title (Shipping).';
                }
                field("name (Shipping)"; "name (Shipping)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the name (Shipping).';
                }
                field("name2 (Shipping)"; "name2 (Shipping)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the name2 (Shipping).';
                }
                field("street (Shipping)"; "street (Shipping)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the street (Shipping).';
                }
                field("housenumber (Shipping)"; "housenumber (Shipping)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the housenumber (Shipping).';
                }
                field("addressSecondLine (Shipping)"; "addressSecondLine (Shipping)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the addressSecondLine (Shipping).';
                }
                field("zip (Shipping)"; "zip (Shipping)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the zip (Shipping).';
                }
                field("city (Shipping)"; "city (Shipping)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the city (Shipping).';
                }
                field("iso_country (Shipping)"; "iso_country (Shipping)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the iso_country (Shipping).';
                }
                field(shippingMethodId; shippingMethodId)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the shippingMethodId.';
                }
                field(paymentMethodId; paymentMethodId)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the paymentMethodId.';
                }
                field(language; language)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the language.';
                }
                field("state (Shipping)"; "state (Shipping)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the state (Shipping).';
                }
                field(transactionId; transactionId)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the transactionId.';
                }
                field("phone (Shipping)"; "phone (Shipping)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the phone (Shipping).';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079292; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control5079291; Notes)
            {
                ApplicationArea = All;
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
                    ApplicationArea = All;
                    Caption = '&Create Document';
                    Tooltip = '&Create Document';
                    Image = CreateDocument;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        WebshopDocumentImportMgt_LC: Codeunit "BET FN WS Document Import Mgt";
                    begin
                        Clear(WebshopDocumentImportMgt_LC);
                        WebshopDocumentImportMgt_LC.ImportWebshopDocument(Rec);
                    end;
                }
                action("&Marked Create Sales Order")
                {
                    ApplicationArea = All;
                    Caption = '&Marked Create Document';
                    Tooltip = '&Marked Create Document';
                    Image = CreateDocument;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        WebshopDocumentHeader_LT: Record "BET FN WS Document Header";
                        WebshopDocumentImportMgt_LC: Codeunit "BET FN WS Document Import Mgt";
                    begin
                        Clear(WebshopDocumentImportMgt_LC);
                        CurrPage.SetSelectionFilter(WebshopDocumentHeader_LT);
                        WebshopDocumentImportMgt_LC.BatchImportWebshopDocument(WebshopDocumentHeader_LT, true);
                    end;
                }
                action("Export XML")
                {
                    ApplicationArea = All;
                    Caption = 'Export XML';
                    Tooltip = 'Export XML';
                    Image = XMLFile;

                    trigger OnAction()
                    var
                        WebshopOrderImport_LX: XMLport "BET FN WS Order Import";
                    begin
                        Clear(WebshopOrderImport_LX);
                        WebshopOrderImport_LX.SetTableView(Rec);
                        WebshopOrderImport_LX.Run();
                    end;
                }
                action(Action50001)
                {
                    ApplicationArea = All;
                    Caption = 'Export XML';
                    Tooltip = 'Export XML';
                    Image = XMLFile;

                    trigger OnAction()
                    var
                        WebshopReturnImport_LX: XMLport "BET FN WS Return Import";
                    begin
                        Clear(WebshopReturnImport_LX);
                        WebshopReturnImport_LX.SetTableView(Rec);
                        WebshopReturnImport_LX.Run();
                    end;
                }
                action("Archive Order")
                {
                    ApplicationArea = All;
                    Caption = 'Archive Order';
                    Tooltip = 'Archive Order';
                    Image = Archive;

                    trigger OnAction()
                    var
                        WebshopDocumentImportMgt_LC: Codeunit "BET FN WS Document Import Mgt";
                    begin
                        Clear(WebshopDocumentImportMgt_LC);
                        WebshopDocumentImportMgt_LC.ManuallyArchiveWebshopDocument(Rec);
                    end;
                }
            }
        }
    }
}

