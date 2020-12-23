/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
page 5407586 "BET FN WS Documents Archive"
{
    // [be-commerce]

    ApplicationArea = All;
    Caption = 'Webshop Documents Archive';
    CardPageID = "BET FN WS Document Archive";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    PromotedActionCategories = 'New,Process,Report,Functions';
    SourceTable = "BET FN WS Document Header Arch";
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
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Checked.';
                    Visible = false;
                }
                field("No."; "No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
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
                field("Has Error"; "Has Error")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the document has an error.';
                }
                field("Order Change"; "Order Change")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Change.';
                    Visible = false;
                }
                field("Error Text"; "Error Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Error Text.';
                }
                field(Skip; Skip)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Skip.';
                }
                field("Document created"; "Document created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Document has been created.';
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
                field("Document Type"; "Document Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Type.';
                }
                field("Document No."; "Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                }
                field(orderId; orderId)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the orderId.';
                }
                field("Event No."; "Event No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Event No.';
                }
                field(Warning; Warning)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Warning.';
                    Visible = false;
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
                field("Currency Code"; "Currency Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Code.';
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
                field("Gift Wrapped"; "Gift Wrapped")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Gift Wrapped.';
                }
                field("Bill to Customer No."; "Bill to Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Bill to Customer No.';
                }
                field("Bill to Contact No."; "Bill to Contact No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Bill to Contact No.';
                }
                field("Payment Method Code"; "Payment Method Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Payment Method Code.';
                }
                field("Vouchers Total"; "Vouchers Total")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vouchers Total.';
                }
                field("No. Series"; "No. Series")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No. Series.';
                    Visible = false;
                }
                field("Release Prepayment"; "Release Prepayment")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Release Prepayment.';
                }
                field("Archived Datetime"; "Archived Datetime")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Archive Date and Archive Time.';
                }
                field("Archived from"; "Archived from")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the archiving user.';
                }
                field("Ship-to Code"; "Ship-to Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Code.';
                }
                field("Consider pickup by customer"; "Consider pickup by customer")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Consider pickup by customer.';
                }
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
                field(addressSecondLine; addressSecondLine)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the addressSecondLine.';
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
                field("addressSecondLine (Shipping)"; "addressSecondLine (Shipping)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the addressSecondLine (Shipping).';
                }
                field("state (Shipping)"; "state (Shipping)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the state (Shipping).';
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
                field("phone (Shipping)"; "phone (Shipping)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the phone (Shipping).';
                }
                field(transactionId; transactionId)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the transactionId.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079293; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control5079292; Notes)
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
        }
    }
}

