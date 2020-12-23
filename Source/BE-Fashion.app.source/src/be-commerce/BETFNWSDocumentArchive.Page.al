/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
page 5407587 "BET FN WS Document Archive"
{
    // [be-commerce]

    Caption = 'Webshop Document Archive';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Document;
    RefreshOnActivate = true;
    SourceTable = "BET FN WS Document Header Arch";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; "No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field("Has Error"; "Has Error")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the document has an error.';
                }
                field(Warning; Warning)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Warning.';
                }
                field("Error Text"; "Error Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Error Text.';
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
                field("Order Change"; "Order Change")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Change.';
                    Visible = true;
                }
                field(orderId; orderId)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the orderId.';
                    Caption = 'orderID';
                }
                field("Document created"; "Document created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Document has been created.';
                }
                field("Document No."; "Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                }
                field("Document Creation Date"; "Document Creation Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Creation Date.';
                }
                field("Document Creation Time"; "Document Creation Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Creation Time.';
                }
            }
            part(WebshopDocumentsLinesArchive; "BET FN WS Doc Lns Arch Subp")
            {
                ApplicationArea = All;
                Caption = 'Webshop Document Lines Archive';
                SubPageLink = "Document No." = FIELD("No.");
            }
            group("Converted Data")
            {
                Caption = 'Converted Data';
                field("Webshop Channel Code"; "Webshop Channel Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Webshop Channel Code.';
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
                field("Order Type"; "Order Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Type.';
                }
                field("Order Date"; "Order Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Date.';
                }
                field("Order Time"; "Order Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Time.';
                }
                field("Warhouse Shipment Date"; "Warhouse Shipment Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Warhouse Shipment Date.';
                }
                group("Order Values")
                {
                    Caption = 'Order Values';
                    field("Currency Code"; "Currency Code")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Currency Code.';
                    }
                    field("Sub Total"; "Sub Total")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Sub Total.';
                    }
                    field("Lines Total to pay"; "Lines Total to pay")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Lines Total to pay.';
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
                    field("Payment Cost"; "Payment Cost")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Payment Cost.';
                    }
                    field("Lines Total"; "Lines Total")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Lines Total.';
                        Caption = 'Lines Total';
                    }
                    field("Total Amount"; "Total Amount")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Total Amount.';
                    }
                }
                field("Gift Wrapped"; "Gift Wrapped")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Gift Wrapped.';
                }
                field("Customer No."; "Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer No.';
                }
                field("Country/Region Code"; "Country/Region Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Country/Region Code.';
                }
                field("Ship-to Country/Region Code"; "Ship-to Country/Region Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Country/Region Code.';
                }
                field("Shipping Method ID"; "Shipping Method ID")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Method ID.';
                }
                field("Shipping Agent Code"; "Shipping Agent Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Agent Code.';
                }
                field("Shipping Agent Service Code"; "Shipping Agent Service Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Agent Service Code.';
                }
                field("Payment Method ID"; "Payment Method ID")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Payment Method ID.';
                }
                field("Language Code"; "Language Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Language Code.';
                }
                field("Payment Method Code"; "Payment Method Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Payment Method Code.';
                }
                field("Ship-to Code"; "Ship-to Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Code.';
                }
            }
            group("Order Data")
            {
                Caption = 'Order Data';
                field(webshopChannel; webshopChannel)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the webshopChannel.';
                }
                field(subclient; subclient)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the subclient.';
                }
                field(customerIP; customerIP)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the customerIP.';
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
                field(adChannel; adChannel)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the adChannel.';
                }
                field(adMedia; adMedia)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the adMedia.';
                }
                field(customerComment; customerComment)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the customerComment.';
                }
                field(shippingMethodId; shippingMethodId)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the shippingMethodId.';
                }
                field(language; language)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the language.';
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
                field(paymentCosts; paymentCosts)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the paymentCosts.';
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
                field(paymentMethodId; paymentMethodId)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the paymentMethodId.';
                }
                field(transactionId; transactionId)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the transactionId.';
                }
                field(warhouseShipmentDate; warhouseShipmentDate)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the warhouseShipmentDate.';
                }
            }
            group(Auftragsadresse)
            {
                Caption = 'Order Data';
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
                field(email; email)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the email.';
                }
                field(phone; phone)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the phone no.';
                }
            }
            group("Billing Address")
            {
                Caption = 'Billing Address';
                field("customerNo (Billing)"; "customerNo (Billing)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the customerNo (Billing).';
                }
                field("contactNo (Billing)"; "contactNo (Billing)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the contactNo (Billing).';
                }
                field("salutation (Billing)"; "salutation (Billing)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the salutation (Billing).';
                }
                field("title (Billing)"; "title (Billing)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the title (Billing).';
                }
                field("name (Billing)"; "name (Billing)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the name (Billing).';
                }
                field("name2 (Billing)"; "name2 (Billing)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the name2 (Billing).';
                }
                field("street (Billing)"; "street (Billing)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the street (Billing).';
                }
                field("housenumber (Billing)"; "housenumber (Billing)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the housenumber (Billing).';
                }
                field("addressSecondLine (Billing)"; "addressSecondLine (Billing)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the addressSecondLine (Billing).';
                }
                field("zip (Billing)"; "zip (Billing)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the zip (Billing).';
                }
                field("city (Billing)"; "city (Billing)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the city (Billing).';
                }
                field("iso_country (Billing)"; "iso_country (Billing)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the iso_country (Billing).';
                }
                field("state (Billing)"; "state (Billing)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the state (Billing).';
                }
                field("email (Billing)"; "email (Billing)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the email (Billing).';
                }
                field("phone (Billing)"; "phone (Billing)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the phone (Billing).';
                }
            }
            group("Shipping Address")
            {
                Caption = 'Shipping Address';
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
                field("state (Shipping)"; "state (Shipping)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the state (Shipping).';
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
            part(WebshopDocHeaderFactbox; "BET FN WS Document Hdr FactB")
            {
                ApplicationArea = All;
                Caption = 'Webshop Order Detail';
            }
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            action("&Show Document")
            {
                ApplicationArea = All;
                Caption = '&Show Document';
                Tooltip = '&Show Document';
                Image = Document;
                Promoted = false;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;

                trigger OnAction()
                var
                    WebshopMgt_LC: Codeunit "BET FN WS Mgt";
                begin
                    Clear(WebshopMgt_LC);
                    WebshopMgt_LC.ShowDocuments(Rec);
                end;
            }
        }
        area(processing)
        {
            action("Delete Archive an move to container")
            {
                ApplicationArea = All;
                Caption = 'Delete Archive an move to container';
                Tooltip = 'Delete Archive an move to container';
                Image = Undo;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;

                trigger OnAction()
                var
                    WebshopDocumentImportMgt_LC: Codeunit "BET FN WS Document Import Mgt";
                begin
                    //BEDAV SF 03.09.15
                    Clear(WebshopDocumentImportMgt_LC);
                    WebshopDocumentImportMgt_LC.UndoArchive(Rec);
                end;
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        CurrPage.WebshopDocHeaderFactbox.Page.SetDocHeader("No.");
    end;
}

