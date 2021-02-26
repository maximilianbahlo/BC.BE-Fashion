/// <summary>
/// 
/// 
/// Modules: [be-commerce]
/// </summary>
page 5407587 "BET FN WS Document Archive"
{
    UsageCategory = None;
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
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field("Has Error"; Rec."Has Error")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the document has an error.';
                }
                field(Warning; Rec.Warning)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Warning.';
                }
                field("Error Text"; Rec."Error Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Error Text.';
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
                field("Order Change"; Rec."Order Change")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Change.';
                    Visible = true;
                }
                field(orderId; Rec.orderId)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the orderId.';
                    Caption = 'orderID';
                }
                field("Document created"; Rec."Document created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Document has been created.';
                }
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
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
                field("Webshop Channel Code"; Rec."Webshop Channel Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Webshop Channel Code.';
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
                field("Warhouse Shipment Date"; Rec."Warhouse Shipment Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Warhouse Shipment Date.';
                }
                group("Order Values")
                {
                    Caption = 'Order Values';
                    field("Currency Code"; Rec."Currency Code")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Currency Code.';
                    }
                    field("Sub Total"; Rec."Sub Total")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Sub Total.';
                    }
                    field("Lines Total to pay"; Rec."Lines Total to pay")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Lines Total to pay.';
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
                    field("Payment Cost"; Rec."Payment Cost")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Payment Cost.';
                    }
                    field("Lines Total"; Rec."Lines Total")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Lines Total.';
                        Caption = 'Lines Total';
                    }
                    field("Total Amount"; Rec."Total Amount")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Total Amount.';
                    }
                }
                field("Gift Wrapped"; Rec."Gift Wrapped")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Gift Wrapped.';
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
                field("Shipping Agent Code"; Rec."Shipping Agent Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Agent Code.';
                }
                field("Shipping Agent Service Code"; Rec."Shipping Agent Service Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Agent Service Code.';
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
                field("Payment Method Code"; Rec."Payment Method Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Payment Method Code.';
                }
                field("Ship-to Code"; Rec."Ship-to Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Code.';
                }
            }
            group("Order Data")
            {
                Caption = 'Order Data';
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
                field(customerComment; Rec.customerComment)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the customerComment.';
                }
                field(shippingMethodId; Rec.shippingMethodId)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the shippingMethodId.';
                }
                field(language; Rec.language)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the language.';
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
                field(paymentCosts; Rec.paymentCosts)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the paymentCosts.';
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
                field(paymentMethodId; Rec.paymentMethodId)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the paymentMethodId.';
                }
                field(transactionId; Rec.transactionId)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the transactionId.';
                }
                field(warhouseShipmentDate; Rec.warhouseShipmentDate)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the warhouseShipmentDate.';
                }
            }
            group(Auftragsadresse)
            {
                Caption = 'Order Data';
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
            }
            group("Billing Address")
            {
                Caption = 'Billing Address';
                field("customerNo (Billing)"; Rec."customerNo (Billing)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the customerNo (Billing).';
                }
                field("contactNo (Billing)"; Rec."contactNo (Billing)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the contactNo (Billing).';
                }
                field("salutation (Billing)"; Rec."salutation (Billing)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the salutation (Billing).';
                }
                field("title (Billing)"; Rec."title (Billing)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the title (Billing).';
                }
                field("name (Billing)"; Rec."name (Billing)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the name (Billing).';
                }
                field("name2 (Billing)"; Rec."name2 (Billing)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the name2 (Billing).';
                }
                field("street (Billing)"; Rec."street (Billing)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the street (Billing).';
                }
                field("housenumber (Billing)"; Rec."housenumber (Billing)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the housenumber (Billing).';
                }
                field("addressSecondLine (Billing)"; Rec."addressSecondLine (Billing)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the addressSecondLine (Billing).';
                }
                field("zip (Billing)"; Rec."zip (Billing)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the zip (Billing).';
                }
                field("city (Billing)"; Rec."city (Billing)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the city (Billing).';
                }
                field("iso_country (Billing)"; Rec."iso_country (Billing)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the iso_country (Billing).';
                }
                field("state (Billing)"; Rec."state (Billing)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the state (Billing).';
                }
                field("email (Billing)"; Rec."email (Billing)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the email (Billing).';
                }
                field("phone (Billing)"; Rec."phone (Billing)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the phone (Billing).';
                }
            }
            group("Shipping Address")
            {
                Caption = 'Shipping Address';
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
                field("state (Shipping)"; Rec."state (Shipping)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the state (Shipping).';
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
        CurrPage.WebshopDocHeaderFactbox.Page.SetDocHeader(Rec."No.");
    end;
}

