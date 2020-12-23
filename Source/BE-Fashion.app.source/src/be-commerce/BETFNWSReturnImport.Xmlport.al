/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
xmlport 5407556 "BET FN WS Return Import"
{
    // Fashion [be-commerce]

    Caption = 'Webshop Return Import';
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
                fieldelement(testReturn; "Webshop Document Header".testOrder)
                {
                }
                textelement(returnOrder)
                {
                    MaxOccurs = Once;
                    fieldelement(returnId; "Webshop Document Header".orderId)
                    {
                    }
                    fieldelement(orderType; "Webshop Document Header".orderType)
                    {
                    }
                    fieldelement(returnDate; "Webshop Document Header".orderDate)
                    {
                    }
                    fieldelement(customerComment; "Webshop Document Header".customerComment)
                    {
                    }
                    fieldelement(customerNo; "Webshop Document Header".customerNo)
                    {
                    }
                    fieldelement(contactNo; "Webshop Document Header".contactNo)
                    {
                    }
                    textelement(returnOrderLines)
                    {
                        MaxOccurs = Once;
                        tableelement("Webshop Document Line"; "BET FN WS Document Line")
                        {
                            LinkFields = "Document No." = FIELD("No.");
                            LinkTable = "Webshop Document Header";
                            XmlName = 'returnOrderLine';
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
                            fieldelement(amount; "Webshop Document Line".amount)
                            {
                            }
                            fieldelement(orderNo; "Webshop Document Line".orderNo)
                            {
                            }
                            fieldelement(orderLineNo; "Webshop Document Line".orderLineNo)
                            {
                            }
                            fieldelement(returnReason; "Webshop Document Line".returnReason)
                            {
                            }
                            fieldelement(lineDescription; "Webshop Document Line".lineDescription)
                            {
                            }
                            fieldelement(lineDescription2; "Webshop Document Line".lineDescription2)
                            {
                            }
                        }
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
        WebshopMgt_GC.CreateWebshopEventJournalEntry(WebshopEventJournal_GT, true, 6, Xmlport::"BET FN WS Return Import", WebshopChannel_G);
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

