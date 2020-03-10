page 5407587 "Webshop Document Archive"
{
    // BE.Commerce

    Caption = 'Webshop Document Archive';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Document;
    RefreshOnActivate = true;
    SourceTable = "Webshop Document Header Arch.";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; "No.")
                {
                }
                field("Has Error"; "Has Error")
                {
                }
                field(Warning; Warning)
                {
                }
                field("Error Text"; "Error Text")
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
                field("Order Change"; "Order Change")
                {
                    Visible = true;
                }
                field(orderId; orderId)
                {
                    Caption = 'orderID';
                }
                field("Document created"; "Document created")
                {
                }
                field("Document No."; "Document No.")
                {
                }
                field("Document Creation Date"; "Document Creation Date")
                {
                }
                field("Document Creation Time"; "Document Creation Time")
                {
                }
            }
            part(WebshopDocumentsLinesArchive; "Webshop Document Lines Arch. S")
            {
                Caption = 'Webshop Document Lines Archive';
                SubPageLink = "Document No." = FIELD("No.");
            }
            group("Converted Data")
            {
                Caption = 'Converted Data';
                field("Webshop Channel Code"; "Webshop Channel Code")
                {
                }
                field("Test Order"; "Test Order")
                {
                }
                field("registered Customer"; "registered Customer")
                {
                }
                field("Order Type"; "Order Type")
                {
                }
                field("Order Date"; "Order Date")
                {
                }
                field("Order Time"; "Order Time")
                {
                }
                field("Warhouse Shipment Date"; "Warhouse Shipment Date")
                {
                }
                group("Order Values")
                {
                    Caption = 'Order Values';
                    field("Currency Code"; "Currency Code")
                    {
                    }
                    field("Sub Total"; "Sub Total")
                    {
                    }
                    field("Lines Total to pay"; "Lines Total to pay")
                    {
                    }
                    field("VAT Amount"; "VAT Amount")
                    {
                    }
                    field("Shipping Cost"; "Shipping Cost")
                    {
                    }
                    field("Payment Cost"; "Payment Cost")
                    {
                    }
                    field("Lines Total"; "Lines Total")
                    {
                        Caption = 'Lines Total';
                    }
                    field("Total Amount"; "Total Amount")
                    {
                    }
                }
                field("Gift Wrapped"; "Gift Wrapped")
                {
                }
                field("Customer No."; "Customer No.")
                {
                }
                field("Country/Region Code"; "Country/Region Code")
                {
                }
                field("Ship-to Country/Region Code"; "Ship-to Country/Region Code")
                {
                }
                field("Shipping Method ID"; "Shipping Method ID")
                {
                }
                field("Shipping Agent Code"; "Shipping Agent Code")
                {
                }
                field("Shipping Agent Service Code"; "Shipping Agent Service Code")
                {
                }
                field("Payment Method ID"; "Payment Method ID")
                {
                }
                field("Language Code"; "Language Code")
                {
                }
                field("Payment Method Code"; "Payment Method Code")
                {
                }
                field("Ship-to Code"; "Ship-to Code")
                {
                }
            }
            group("Order Data")
            {
                Caption = 'Order Data';
                field(webshopChannel; webshopChannel)
                {
                }
                field(subclient; subclient)
                {
                }
                field(customerIP; customerIP)
                {
                }
                field(orderType; orderType)
                {
                }
                field(orderDate; orderDate)
                {
                }
                field(adChannel; adChannel)
                {
                }
                field(adMedia; adMedia)
                {
                }
                field(customerComment; customerComment)
                {
                }
                field(shippingMethodId; shippingMethodId)
                {
                }
                field(language; language)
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
                field(paymentCosts; paymentCosts)
                {
                }
                field(totalAmount; totalAmount)
                {
                }
                field(currency; currency)
                {
                }
                field(paymentMethodId; paymentMethodId)
                {
                }
                field(transactionId; transactionId)
                {
                }
                field(warhouseShipmentDate; warhouseShipmentDate)
                {
                }
            }
            group(Auftragsadresse)
            {
                Caption = 'Order Data';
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
                field(email; email)
                {
                }
                field(phone; phone)
                {
                }
            }
            group("Billing Address")
            {
                Caption = 'Billing Address';
                field("customerNo (Billing)"; "customerNo (Billing)")
                {
                }
                field("contactNo (Billing)"; "contactNo (Billing)")
                {
                }
                field("salutation (Billing)"; "salutation (Billing)")
                {
                }
                field("title (Billing)"; "title (Billing)")
                {
                }
                field("name (Billing)"; "name (Billing)")
                {
                }
                field("name2 (Billing)"; "name2 (Billing)")
                {
                }
                field("street (Billing)"; "street (Billing)")
                {
                }
                field("housenumber (Billing)"; "housenumber (Billing)")
                {
                }
                field("addressSecondLine (Billing)"; "addressSecondLine (Billing)")
                {
                }
                field("zip (Billing)"; "zip (Billing)")
                {
                }
                field("city (Billing)"; "city (Billing)")
                {
                }
                field("iso_country (Billing)"; "iso_country (Billing)")
                {
                }
                field("state (Billing)"; "state (Billing)")
                {
                }
                field("email (Billing)"; "email (Billing)")
                {
                }
                field("phone (Billing)"; "phone (Billing)")
                {
                }
            }
            group("Shipping Address")
            {
                Caption = 'Shipping Address';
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
                field("state (Shipping)"; "state (Shipping)")
                {
                }
                field("phone (Shipping)"; "phone (Shipping)")
                {
                }
            }
        }
        area(factboxes)
        {
            part(WebshopDocHeaderFactbox; "Webshop Doc. Header Factbox")
            {
                Caption = 'Webshop Order Detail';
            }
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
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
                Caption = '&Show Document';
                Image = Document;
                Promoted = false;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;

                trigger OnAction()
                var
                    WebshopMgt_LC: Codeunit "Webshop Mgt.";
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
                Caption = 'Delete Archive an move to container';
                Image = Undo;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;

                trigger OnAction()
                var
                    WebshopDocumentImportMgt_LC: Codeunit "Webshop Document Import Mgt.";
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

