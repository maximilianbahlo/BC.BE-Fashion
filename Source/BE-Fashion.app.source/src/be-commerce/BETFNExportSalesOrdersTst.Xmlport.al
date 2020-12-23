/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
xmlport 5407560 "BET FN Export Sales Orders Tst"
{
    // Fashion [be-commerce]
    // BEDAV SF 16.02.16 WA Datum Kopf und Zeilen

    Caption = 'Webshop Order Import';
    Encoding = UTF8;
    FormatEvaluate = Xml;
    UseDefaultNamespace = true;

    schema
    {
        textelement(webshopDocumentHeaders)
        {
            MaxOccurs = Once;
            tableelement("Sales Header"; "Sales Header")
            {
                RequestFilterFields = "No.";
                XmlName = 'webshopDocumentHeader';
                SourceTableView = SORTING("No.");
                fieldelement(channel; "Sales Header"."BET FN WS Channel Code")
                {
                }
                textelement(subclient)
                {
                }
                textelement(customerIP)
                {
                }
                fieldelement(language; "Sales Header"."Language Code")
                {
                }
                textelement(testOrder)
                {
                }
                textelement(registeredCustomer)
                {
                }
                textelement(order)
                {
                    MaxOccurs = Once;
                    fieldelement(orderId; "Sales Header"."External Document No.")
                    {
                    }
                    fieldelement(orderType; "Sales Header"."Document Type")
                    {
                    }
                    fieldelement(orderDate; "Sales Header"."Order Date")
                    {
                    }
                    textelement(adChannel)
                    {
                    }
                    textelement(adMedia)
                    {
                    }
                    textelement(subtotal)
                    {
                    }
                    textelement(tax)
                    {
                    }
                    textelement(totalAmount)
                    {
                    }
                    fieldelement(currency; "Sales Header"."Currency Code")
                    {
                        MaxOccurs = Once;
                    }
                    textelement(giftWrapped)
                    {
                    }
                    textelement(customsDuty)
                    {
                    }
                    textelement(ustIdNo)
                    {
                    }
                    textelement(customerComment)
                    {
                    }
                    fieldelement(warhouseShipmentDate; "Sales Header"."Shipment Date")
                    {
                    }
                    textelement(orderlines)
                    {
                        MaxOccurs = Once;
                        tableelement("Sales Line"; "Sales Line")
                        {
                            LinkFields = "Document Type" = FIELD("Document Type"), "Document No." = FIELD("No.");
                            LinkTable = "Sales Header";
                            XmlName = 'orderline';
                            SourceTableView = SORTING("Document No.", "Line No.");
                            fieldelement(id; "Sales Line"."Line No.")
                            {
                            }
                            fieldelement(type; "Sales Line".Type)
                            {
                            }
                            fieldelement(itemNumber; "Sales Line"."No.")
                            {
                            }
                            fieldelement(variant; "Sales Line"."Variant Code")
                            {
                            }
                            fieldelement(singlePrice; "Sales Line"."Unit Price")
                            {
                            }
                            fieldelement(amount; "Sales Line"."Line Amount")
                            {
                            }
                            textelement(voucherCode)
                            {
                            }
                            fieldelement(discountAmount; "Sales Line"."Line Discount Amount")
                            {
                            }
                            textelement(requestLocation)
                            {
                            }
                            fieldelement(lineDescription; "Sales Line".Description)
                            {
                            }
                            fieldelement(lineDescription2; "Sales Line"."Description 2")
                            {
                            }
                            fieldelement(warhouseShipmentDateLine; "Sales Line"."Shipment Date")
                            {
                            }
                        }
                    }
                }
                textelement(sellToAddress)
                {
                    MaxOccurs = Once;
                    fieldelement(customerNo; "Sales Header"."Sell-to Customer No.")
                    {
                    }
                    textelement(contactNo)
                    {
                    }
                    textelement(salutation)
                    {
                    }
                    textelement(title)
                    {
                    }
                    fieldelement(name; "Sales Header"."Sell-to Customer Name")
                    {
                    }
                    fieldelement(name2; "Sales Header"."Sell-to Customer Name 2")
                    {
                    }
                    fieldelement(street; "Sales Header"."Sell-to Address")
                    {
                    }
                    textelement(housenumber)
                    {
                    }
                    fieldelement(addressSecondLine; "Sales Header"."Sell-to Address 2")
                    {
                    }
                    fieldelement(zip; "Sales Header"."Sell-to Post Code")
                    {
                    }
                    fieldelement(city; "Sales Header"."Sell-to City")
                    {
                        MinOccurs = Zero;
                    }
                    fieldelement(country; "Sales Header"."Sell-to Country/Region Code")
                    {
                    }
                    fieldelement(state; "Sales Header"."Sell-to County")
                    {
                    }
                    textelement(email)
                    {
                    }
                    textelement(phone)
                    {
                    }
                }
                textelement(billingAddress)
                {
                    MaxOccurs = Once;
                    fieldelement(billingCustomerNo; "Sales Header"."Bill-to Customer No.")
                    {
                    }
                    textelement(billingContactNo)
                    {
                    }
                    textelement(billingSalutation)
                    {
                    }
                    textelement(billingTitle)
                    {
                    }
                    fieldelement(billingName; "Sales Header"."Bill-to Name")
                    {
                    }
                    fieldelement(billingName2; "Sales Header"."Bill-to Name 2")
                    {
                    }
                    fieldelement(billingStreet; "Sales Header"."Bill-to Address")
                    {
                    }
                    textelement(billingHousenumber)
                    {
                    }
                    fieldelement(billingAddressSecondLine; "Sales Header"."Bill-to Address 2")
                    {
                    }
                    fieldelement(billingZip; "Sales Header"."Bill-to Post Code")
                    {
                    }
                    fieldelement(billingCity; "Sales Header"."Bill-to City")
                    {
                    }
                    fieldelement(billingCountry; "Sales Header"."Bill-to Country/Region Code")
                    {
                    }
                    fieldelement(billingState; "Sales Header"."Bill-to County")
                    {
                    }
                    textelement(billingEmail)
                    {
                    }
                    textelement(billingPhone)
                    {
                    }
                }
                textelement("<deliveryaddress>")
                {
                    MaxOccurs = Once;
                    XmlName = 'deliveryAddress';
                    textelement(deliverySalutation)
                    {
                    }
                    textelement(deliveryTitle)
                    {
                    }
                    fieldelement(deliveryName; "Sales Header"."Ship-to Name")
                    {
                    }
                    fieldelement(deliveryName2; "Sales Header"."Ship-to Name 2")
                    {
                    }
                    fieldelement(deliveryStreet; "Sales Header"."Ship-to Address")
                    {
                    }
                    textelement(deliveryHousenumber)
                    {
                    }
                    fieldelement(deliveryAddressSecondLine; "Sales Header"."Ship-to Address 2")
                    {
                    }
                    fieldelement(deliveryZip; "Sales Header"."Ship-to Post Code")
                    {
                    }
                    fieldelement(deliveryCity; "Sales Header"."Ship-to City")
                    {
                    }
                    fieldelement(deliveryCountry; "Sales Header"."Ship-to Country/Region Code")
                    {
                    }
                    fieldelement(deliveryState; "Sales Header"."Ship-to County")
                    {
                    }
                    textelement(deliveryPhone)
                    {
                    }
                }
                fieldelement(shippingMethodId; "Sales Header"."Shipment Method Code")
                {
                }
                textelement(shippingCosts)
                {
                }
                textelement("<paymenttype>")
                {
                    MaxOccurs = Once;
                    XmlName = 'paymentType';
                    fieldelement(paymentMethodId; "Sales Header"."Payment Method Code")
                    {
                    }
                    textelement(transactionId)
                    {
                    }
                    textelement(paymentCosts)
                    {
                    }
                }

                trigger OnBeforeInsertRecord()
                begin
                    NextCommentLineNo_G := 10000;
                end;
            }
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    trigger OnPostXmlPort()
    begin
        WebshopMgt_GC.FinishWebshopEventJournalEntry(WebshopEventJournal_GT, false, '');
    end;

    trigger OnPreXmlPort()
    begin
        Clear(WebshopEventJournal_GT);
        WebshopMgt_GC.CreateWebshopEventJournalEntry(WebshopEventJournal_GT, true, 6, Xmlport::"BET FN WS Order Import", WebshopChannel_G);
    end;

    var
        WebshopEventJournal_GT: Record "BET FN WS Event Journal";
        WebshopMgt_GC: Codeunit "BET FN WS Mgt";
        WebshopChannel_G: Code[10];
        NextCommentLineNo_G: Integer;

    [Scope('OnPrem')]
    procedure SetWebshopChannel(WebshopChannel_P: Code[10])
    begin
        WebshopChannel_G := WebshopChannel_P;
    end;
}

