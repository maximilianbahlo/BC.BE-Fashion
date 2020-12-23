/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
xmlport 5407558 "BET FN WS Reservatio Import"
{
    // Fashion [be-commerce]

    Caption = 'Webshop Reservation Import';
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
                fieldelement(testReservation; "Webshop Document Header".testOrder)
                {
                }
                fieldelement(registeredCustomer; "Webshop Document Header".registeredCustomer)
                {
                }
                textelement(reservationOrder)
                {
                    MaxOccurs = Once;
                    fieldelement(reservationOrderId; "Webshop Document Header".orderId)
                    {
                    }
                    fieldelement(orderType; "Webshop Document Header".orderType)
                    {
                    }
                    fieldelement(orderDate; "Webshop Document Header".orderDate)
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
                    }
                    fieldelement(customerComment; "Webshop Document Header".customerComment)
                    {
                    }
                    textelement(reservationOrderLines)
                    {
                        MaxOccurs = Once;
                        tableelement("Webshop Document Line"; "BET FN WS Document Line")
                        {
                            LinkFields = "Document No." = FIELD("No.");
                            LinkTable = "Webshop Document Header";
                            XmlName = 'reservationOrderLine';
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
                            fieldelement(reservationLocation; "Webshop Document Line"."reservation/requestLocation")
                            {
                            }
                        }
                    }
                }
                textelement(address)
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
        WebshopMgt_GC.CreateWebshopEventJournalEntry(WebshopEventJournal_GT, true, 6, Xmlport::"BET FN WS Reservatio Import", WebshopChannel_G);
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

