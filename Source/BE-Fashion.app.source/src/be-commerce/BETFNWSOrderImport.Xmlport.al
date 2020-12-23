/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
xmlport 5407555 "BET FN WS Order Import"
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
            tableelement("Webshop Document Header"; "BET FN WS Document Header")
            {
                RequestFilterFields = "No.";
                XmlName = 'webshopDocumentHeader';
                SourceTableView = SORTING("No.");
                fieldelement(channel; "Webshop Document Header".webshopChannel)
                {
                }
                fieldelement(subclient; "Webshop Document Header".subclient)
                {
                }
                fieldelement(customerIP; "Webshop Document Header".customerIP)
                {
                }
                fieldelement(language; "Webshop Document Header".language)
                {
                }
                fieldelement(testOrder; "Webshop Document Header".testOrder)
                {
                }
                fieldelement(registeredCustomer; "Webshop Document Header".registeredCustomer)
                {
                }
                textelement(order)
                {
                    MaxOccurs = Once;
                    fieldelement(orderId; "Webshop Document Header".orderId)
                    {
                    }
                    fieldelement(orderType; "Webshop Document Header".orderType)
                    {
                    }
                    fieldelement(orderDate; "Webshop Document Header".orderDate)
                    {
                    }
                    fieldelement(adChannel; "Webshop Document Header".adChannel)
                    {
                    }
                    fieldelement(adMedia; "Webshop Document Header".adMedia)
                    {
                    }
                    fieldelement(subtotal; "Webshop Document Header".subtotal)
                    {
                    }
                    fieldelement(tax; "Webshop Document Header".tax)
                    {
                    }
                    fieldelement(totalAmount; "Webshop Document Header".totalAmount)
                    {
                    }
                    fieldelement(currency; "Webshop Document Header".currency)
                    {
                        MaxOccurs = Once;
                    }
                    fieldelement(giftWrapped; "Webshop Document Header".giftWrapped)
                    {
                    }
                    fieldelement(customsDuty; "Webshop Document Header".customsDuty)
                    {
                    }
                    fieldelement(ustIdNo; "Webshop Document Header".ustIdNo)
                    {
                    }
                    fieldelement(customerComment; "Webshop Document Header".customerComment)
                    {
                    }
                    fieldelement(warhouseShipmentDate; "Webshop Document Header".warhouseShipmentDate)
                    {
                    }
                    textelement(orderlines)
                    {
                        MaxOccurs = Once;
                        tableelement("Webshop Document Line"; "BET FN WS Document Line")
                        {
                            LinkFields = "Document No." = FIELD("No.");
                            LinkTable = "Webshop Document Header";
                            XmlName = 'orderline';
                            SourceTableView = SORTING("Document No.", "Line No.");
                            fieldelement(id; "Webshop Document Line"."Line No.")
                            {
                            }
                            fieldelement(type; "Webshop Document Line".type)
                            {
                            }
                            fieldelement(itemNumber; "Webshop Document Line".itemNumber)
                            {
                            }
                            fieldelement(variant; "Webshop Document Line".variant)
                            {
                            }
                            fieldelement(singlePrice; "Webshop Document Line".singlePrice)
                            {
                            }
                            fieldelement(amount; "Webshop Document Line".amount)
                            {
                            }
                            fieldelement(voucherCode; "Webshop Document Line".voucherCode)
                            {
                            }
                            fieldelement(discountAmount; "Webshop Document Line".discountAmount)
                            {
                            }
                            fieldelement(requestLocation; "Webshop Document Line"."reservation/requestLocation")
                            {
                            }
                            fieldelement(lineDescription; "Webshop Document Line".lineDescription)
                            {
                            }
                            fieldelement(lineDescription2; "Webshop Document Line".lineDescription2)
                            {
                            }
                            fieldelement(warhouseShipmentDateLine; "Webshop Document Line".warhouseShipmentDate)
                            {
                            }
                        }
                    }
                }
                textelement(sellToAddress)
                {
                    MaxOccurs = Once;
                    fieldelement(customerNo; "Webshop Document Header".customerNo)
                    {
                    }
                    fieldelement(contactNo; "Webshop Document Header".contactNo)
                    {
                    }
                    fieldelement(salutation; "Webshop Document Header".salutation)
                    {
                    }
                    fieldelement(title; "Webshop Document Header".title)
                    {
                    }
                    fieldelement(name; "Webshop Document Header".name)
                    {
                    }
                    fieldelement(name2; "Webshop Document Header".name2)
                    {
                    }
                    fieldelement(street; "Webshop Document Header".street)
                    {
                    }
                    fieldelement(housenumber; "Webshop Document Header".housenumber)
                    {
                    }
                    fieldelement(addressSecondLine; "Webshop Document Header".addressSecondLine)
                    {
                    }
                    fieldelement(zip; "Webshop Document Header".zip)
                    {
                    }
                    fieldelement(city; "Webshop Document Header".city)
                    {
                        MinOccurs = Zero;
                    }
                    fieldelement(country; "Webshop Document Header".iso_country)
                    {
                    }
                    fieldelement(state; "Webshop Document Header".state)
                    {
                    }
                    fieldelement(email; "Webshop Document Header".email)
                    {
                    }
                    fieldelement(phone; "Webshop Document Header".phone)
                    {
                    }
                }
                textelement(billingAddress)
                {
                    MaxOccurs = Once;
                    fieldelement(billingCustomerNo; "Webshop Document Header"."customerNo (Billing)")
                    {
                    }
                    fieldelement(billingContactNo; "Webshop Document Header"."contactNo (Billing)")
                    {
                    }
                    fieldelement(billingSalutation; "Webshop Document Header"."salutation (Billing)")
                    {
                    }
                    fieldelement(billingTitle; "Webshop Document Header"."title (Billing)")
                    {
                    }
                    fieldelement(billingName; "Webshop Document Header"."name (Billing)")
                    {
                    }
                    fieldelement(billingName2; "Webshop Document Header"."name2 (Billing)")
                    {
                    }
                    fieldelement(billingStreet; "Webshop Document Header"."street (Billing)")
                    {
                    }
                    fieldelement(billingHousenumber; "Webshop Document Header"."housenumber (Billing)")
                    {
                    }
                    fieldelement(billingAddressSecondLine; "Webshop Document Header"."addressSecondLine (Billing)")
                    {
                    }
                    fieldelement(billingZip; "Webshop Document Header"."zip (Billing)")
                    {
                    }
                    fieldelement(billingCity; "Webshop Document Header"."city (Billing)")
                    {
                    }
                    fieldelement(billingCountry; "Webshop Document Header"."iso_country (Billing)")
                    {
                    }
                    fieldelement(billingState; "Webshop Document Header"."state (Billing)")
                    {
                    }
                    fieldelement(billingEmail; "Webshop Document Header"."email (Billing)")
                    {
                    }
                    fieldelement(billingPhone; "Webshop Document Header"."phone (Billing)")
                    {
                    }
                }
                textelement("<deliveryaddress>")
                {
                    MaxOccurs = Once;
                    XmlName = 'deliveryAddress';
                    fieldelement(deliverySalutation; "Webshop Document Header"."salutation (Shipping)")
                    {
                    }
                    fieldelement(deliveryTitle; "Webshop Document Header"."title (Shipping)")
                    {
                    }
                    fieldelement(deliveryName; "Webshop Document Header"."name (Shipping)")
                    {
                    }
                    fieldelement(deliveryName2; "Webshop Document Header"."name2 (Shipping)")
                    {
                    }
                    fieldelement(deliveryStreet; "Webshop Document Header"."street (Shipping)")
                    {
                    }
                    fieldelement(deliveryHousenumber; "Webshop Document Header"."housenumber (Shipping)")
                    {
                    }
                    fieldelement(deliveryAddressSecondLine; "Webshop Document Header"."addressSecondLine (Shipping)")
                    {
                    }
                    fieldelement(deliveryZip; "Webshop Document Header"."zip (Shipping)")
                    {
                    }
                    fieldelement(deliveryCity; "Webshop Document Header"."city (Shipping)")
                    {
                    }
                    fieldelement(deliveryCountry; "Webshop Document Header"."iso_country (Shipping)")
                    {
                    }
                    fieldelement(deliveryState; "Webshop Document Header"."state (Shipping)")
                    {
                    }
                    fieldelement(deliveryPhone; "Webshop Document Header"."phone (Shipping)")
                    {
                    }
                }
                fieldelement(shippingMethodId; "Webshop Document Header".shippingMethodId)
                {
                }
                fieldelement(shippingCosts; "Webshop Document Header".shippingCosts)
                {
                }
                textelement(paymentType)
                {
                    MaxOccurs = Once;
                    fieldelement(paymentMethodId; "Webshop Document Header".paymentMethodId)
                    {
                    }
                    fieldelement(transactionId; "Webshop Document Header".transactionId)
                    {
                    }
                    fieldelement(paymentCosts; "Webshop Document Header".paymentCosts)
                    {
                    }
                }

                trigger OnAfterInsertRecord()
                begin
                    // Import erfolgreich
                    "Webshop Document Header"."Has Error" := false;
                    "Webshop Document Header"."Import Date" := WorkDate();
                    "Webshop Document Header"."Import Time" := Time();
                    "Webshop Document Header"."Event No." := WebshopEventJournal_GT."Event No.";
                    "Webshop Document Header".Modify();
                end;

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

