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
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field(webshopChannel; Rec.webshopChannel)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the webshopChannel.';
                }
                field("Import Date"; Rec."Import Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Import Date.';
                }
                field("Import Time"; Rec."Import Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Import Time.';
                }
                field("Event No."; Rec."Event No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Event No.';
                }
                field("Has Error"; Rec."Has Error")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the document has an error.';
                }
                field("Error Text"; Rec."Error Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Error Text.';
                }
                field(Skip; Rec.Skip)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Skipped.';
                }
                field("Document Type"; Rec."Document Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Type.';
                }
                field(orderId; Rec.orderId)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the orderId.';
                }
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                    Visible = false;
                }
                field("Order Time"; Rec."Order Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Time.';
                }
                field("Test Order"; Rec."Test Order")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Test Order.';
                }
                field("registered Customer"; Rec."registered Customer")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the registered Customer.';
                }
                field("Sub Total"; Rec."Sub Total")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sub Total.';
                }
                field("VAT Amount"; Rec."VAT Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the VAT Amount.';
                }
                field("Shipping Cost"; Rec."Shipping Cost")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Cost.';
                }
                field("Total Amount"; Rec."Total Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Total Amount.';
                }
                field(orderType; Rec.orderType)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the orderType.';
                }
                field(orderDate; Rec.orderDate)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the orderDate.';
                }
                field(subtotal; Rec.subtotal)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the subtotal.';
                }
                field(tax; Rec.tax)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the tax.';
                }
                field(shippingCosts; Rec.shippingCosts)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the shippingCosts.';
                }
                field(totalAmount; Rec.totalAmount)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the totalAmount.';
                }
                field(currency; Rec.currency)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the currency.';
                }
                field(customerComment; Rec.customerComment)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the customerComment.';
                }
                field(customerNo; Rec.customerNo)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the customerNo.';
                }
                field(contactNo; Rec.contactNo)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the contactNo.';
                }
                field(salutation; Rec.salutation)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the salutation.';
                }
                field(title; Rec.title)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the title.';
                }
                field(name; Rec.name)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the name.';
                }
                field(name2; Rec.name2)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the name2.';
                }
                field(street; Rec.street)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the street.';
                }
                field(housenumber; Rec.housenumber)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the housenumber.';
                }
                field(addressSecondLine; Rec.addressSecondLine)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the addressSecondLine.';
                }
                field(zip; Rec.zip)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the zip.';
                }
                field(city; Rec.city)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the city.';
                }
                field(iso_country; Rec.iso_country)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the iso_country.';
                }
                field(state; Rec.state)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the state.';
                }
                field("salutation (Shipping)"; Rec."salutation (Shipping)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the salutation (Shipping).';
                }
                field("title (Shipping)"; Rec."title (Shipping)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the title (Shipping).';
                }
                field("name (Shipping)"; Rec."name (Shipping)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the name (Shipping).';
                }
                field("name2 (Shipping)"; Rec."name2 (Shipping)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the name2 (Shipping).';
                }
                field("street (Shipping)"; Rec."street (Shipping)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the street (Shipping).';
                }
                field("housenumber (Shipping)"; Rec."housenumber (Shipping)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the housenumber (Shipping).';
                }
                field("addressSecondLine (Shipping)"; Rec."addressSecondLine (Shipping)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the addressSecondLine (Shipping).';
                }
                field("zip (Shipping)"; Rec."zip (Shipping)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the zip (Shipping).';
                }
                field("city (Shipping)"; Rec."city (Shipping)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the city (Shipping).';
                }
                field("iso_country (Shipping)"; Rec."iso_country (Shipping)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the iso_country (Shipping).';
                }
                field(shippingMethodId; Rec.shippingMethodId)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the shippingMethodId.';
                }
                field(paymentMethodId; Rec.paymentMethodId)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the paymentMethodId.';
                }
                field(language; Rec.language)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the language.';
                }
                field("state (Shipping)"; Rec."state (Shipping)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the state (Shipping).';
                }
                field(transactionId; Rec.transactionId)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the transactionId.';
                }
                field("phone (Shipping)"; Rec."phone (Shipping)")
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

