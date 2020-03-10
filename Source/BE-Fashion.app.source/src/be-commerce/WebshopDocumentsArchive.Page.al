page 5407586 "Webshop Documents Archive"
{
    // BE.Commerce

    Caption = 'Webshop Documents Archive';
    CardPageID = "Webshop Document Archive";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    PromotedActionCategories = 'New,Process,Report,Functions';
    SourceTable = "Webshop Document Header Arch.";
    UsageCategory = History;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                Editable = false;
                field(Checked; Checked)
                {
                    Visible = false;
                }
                field("No."; "No.")
                {
                }
                field("Import Date"; "Import Date")
                {
                }
                field("Import Time"; "Import Time")
                {
                }
                field("Has Error"; "Has Error")
                {
                }
                field("Order Change"; "Order Change")
                {
                    Visible = false;
                }
                field("Error Text"; "Error Text")
                {
                }
                field(Skip; Skip)
                {
                }
                field("Document created"; "Document created")
                {
                }
                field("Document Creation Date"; "Document Creation Date")
                {
                }
                field("Document Creation Time"; "Document Creation Time")
                {
                }
                field("Document Type"; "Document Type")
                {
                }
                field("Document No."; "Document No.")
                {
                }
                field(orderId; orderId)
                {
                }
                field("Event No."; "Event No.")
                {
                }
                field(Warning; Warning)
                {
                    Visible = false;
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
                field("Currency Code"; "Currency Code")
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
                field("Payment Method ID"; "Payment Method ID")
                {
                }
                field("Language Code"; "Language Code")
                {
                }
                field("Gift Wrapped"; "Gift Wrapped")
                {
                }
                field("Bill to Customer No."; "Bill to Customer No.")
                {
                }
                field("Bill to Contact No."; "Bill to Contact No.")
                {
                }
                field("Payment Method Code"; "Payment Method Code")
                {
                }
                field("Vouchers Total"; "Vouchers Total")
                {
                }
                field("No. Series"; "No. Series")
                {
                    Visible = false;
                }
                field("Release Prepayment"; "Release Prepayment")
                {
                }
                field("Archived Datetime"; "Archived Datetime")
                {
                }
                field("Archived from"; "Archived from")
                {
                }
                field("Ship-to Code"; "Ship-to Code")
                {
                }
                field("Consider pickup by customer"; "Consider pickup by customer")
                {
                }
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
                field(salutation; salutation)
                {
                }
                field(title; title)
                {
                }
                field(name; name)
                {
                }
                field(addressSecondLine; addressSecondLine)
                {
                }
                field(street; street)
                {
                }
                field(housenumber; housenumber)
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
                field("salutation (Shipping)"; "salutation (Shipping)")
                {
                }
                field("title (Shipping)"; "title (Shipping)")
                {
                }
                field("name (Shipping)"; "name (Shipping)")
                {
                }
                field("street (Shipping)"; "street (Shipping)")
                {
                }
                field("housenumber (Shipping)"; "housenumber (Shipping)")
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
                field("addressSecondLine (Shipping)"; "addressSecondLine (Shipping)")
                {
                }
                field("state (Shipping)"; "state (Shipping)")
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
                field("phone (Shipping)"; "phone (Shipping)")
                {
                }
                field(transactionId; transactionId)
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079293; Links)
            {
                Visible = false;
            }
            systempart(Control5079292; Notes)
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
        }
    }
}

