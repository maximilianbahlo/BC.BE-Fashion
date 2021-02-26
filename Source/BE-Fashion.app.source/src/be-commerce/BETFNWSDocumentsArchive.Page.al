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
                field(Checked; Rec.Checked)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Checked.';
                    Visible = false;
                }
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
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
                field("Has Error"; Rec."Has Error")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the document has an error.';
                }
                field("Order Change"; Rec."Order Change")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Change.';
                    Visible = false;
                }
                field("Error Text"; Rec."Error Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Error Text.';
                }
                field(Skip; Rec.Skip)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Skip.';
                }
                field("Document created"; Rec."Document created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Document has been created.';
                }
                field("Document Creation Date"; Rec."Document Creation Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Creation Date.';
                }
                field("Document Creation Time"; Rec."Document Creation Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Creation Time.';
                }
                field("Document Type"; Rec."Document Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Type.';
                }
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                }
                field(orderId; Rec.orderId)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the orderId.';
                }
                field("Event No."; Rec."Event No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Event No.';
                }
                field(Warning; Rec.Warning)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Warning.';
                    Visible = false;
                }
                field("Order Type"; Rec."Order Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Type.';
                }
                field("Order Date"; Rec."Order Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Date.';
                }
                field("Order Time"; Rec."Order Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Time.';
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
                field("Currency Code"; Rec."Currency Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Code.';
                }
                field("Customer No."; Rec."Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer No.';
                }
                field("Country/Region Code"; Rec."Country/Region Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Country/Region Code.';
                }
                field("Ship-to Country/Region Code"; Rec."Ship-to Country/Region Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Country/Region Code.';
                }
                field("Shipping Method ID"; Rec."Shipping Method ID")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Method ID.';
                }
                field("Payment Method ID"; Rec."Payment Method ID")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Payment Method ID.';
                }
                field("Language Code"; Rec."Language Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Language Code.';
                }
                field("Gift Wrapped"; Rec."Gift Wrapped")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Gift Wrapped.';
                }
                field("Bill to Customer No."; Rec."Bill to Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Bill to Customer No.';
                }
                field("Bill to Contact No."; Rec."Bill to Contact No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Bill to Contact No.';
                }
                field("Payment Method Code"; Rec."Payment Method Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Payment Method Code.';
                }
                field("Vouchers Total"; Rec."Vouchers Total")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vouchers Total.';
                }
                field("No. Series"; Rec."No. Series")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No. Series.';
                    Visible = false;
                }
                field("Release Prepayment"; Rec."Release Prepayment")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Release Prepayment.';
                }
                field("Archived Datetime"; Rec."Archived Datetime")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Archive Date and Archive Time.';
                }
                field("Archived from"; Rec."Archived from")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the archiving user.';
                }
                field("Ship-to Code"; Rec."Ship-to Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Code.';
                }
                field("Consider pickup by customer"; Rec."Consider pickup by customer")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Consider pickup by customer.';
                }
                field(webshopChannel; Rec.webshopChannel)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the webshopChannel.';
                }
                field(subclient; Rec.subclient)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the subclient.';
                }
                field(customerIP; Rec.customerIP)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the customerIP.';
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
                field(adChannel; Rec.adChannel)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the adChannel.';
                }
                field(adMedia; Rec.adMedia)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the adMedia.';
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
                field(addressSecondLine; Rec.addressSecondLine)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the addressSecondLine.';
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
                field(email; Rec.email)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the email.';
                }
                field(phone; Rec.phone)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the phone no.';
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
                field("addressSecondLine (Shipping)"; Rec."addressSecondLine (Shipping)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the addressSecondLine (Shipping).';
                }
                field("state (Shipping)"; Rec."state (Shipping)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the state (Shipping).';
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
                field("phone (Shipping)"; Rec."phone (Shipping)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the phone (Shipping).';
                }
                field(transactionId; Rec.transactionId)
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

