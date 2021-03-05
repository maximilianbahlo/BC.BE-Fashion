/// <summary>
/// [calendar]
/// Modules: 
/// </summary>
page 5079447 "BET FN Calendar"
{
    // BEDAV HW 08.09.16 Aktion Monatskalender auskommentiert, da Funktion SetCalendarCode nicht mehr vorhanden

    ApplicationArea = All;
    Caption = 'Calender';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = ListPlus;
    SourceTable = "Company Information";
    UsageCategory = Tasks;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Name.';
                    Editable = false;
                }
                field(City; Rec.City)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the City.';
                    Editable = false;
                }
                field("Salesman Purchaser Filter"; SalesmanPurchaserFilter_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Salesman Purchaser Filter.';
                    Caption = 'Person Filter';

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        SalesmanPurchaser_GT.Reset();
                        if Page.RunModal(0, SalesmanPurchaser_GT) = Action::LookupOK then begin
                            SalesmanPurchaserFilter_G := SalesmanPurchaser_GT.Code;
                        end;
                        CurrPage.KalenderSubform.Page.FashionSetCalendarCodeFilter(Rec."Primary Key", SalesmanPurchaserFilter_G);
                    end;

                    trigger OnValidate()
                    begin
                        if SalesmanPurchaserFilter_G <> '' then
                            SalesmanPurchaser_GT.Get(SalesmanPurchaserFilter_G);
                        CurrPage.KalenderSubform.Page.FashionSetCalendarCodeFilter(Rec."Primary Key", SalesmanPurchaserFilter_G);
                    end;
                }
            }
            part(KalenderSubform; "BET FN Calendar Subpage")
            {
                ApplicationArea = All;
                SubPageView = SORTING("Period Type", "Period Start");
            }
        }
        area(factboxes)
        {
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
            group("&Base Calendar")
            {
                Caption = '&Base Calendar';
                // action("&Monthly Calendar")
                // {
                //    ApplicationArea = All;
                //     Caption = '&Monthly Calendar';
                //     Tooltip = '&Monthly Calendar';

                //     trigger OnAction()
                //     var
                //         GraphicCalendar: Page "Monthly Calendar";
                //     begin
                //         //BEDAV HW 08.09.16 GraphicCalendar.SetCalendarCode(1,0,'','',"Primary Key",CurrPage.KalenderSubform.Page.GetCurrentDate);
                //         //BEDAV HW 08.09.16 GraphicCalendar.Run();
                //     end;
                // }
                action("&Where-Used List")
                {
                    ApplicationArea = All;
                    Caption = '&Where-Used List';
                    Tooltip = 'Where-Used List';
                    Image = "Where-Used";

                    trigger OnAction()
                    var
                        CalendarMgt: Codeunit "Calendar Management";
                        WhereUsedList: Page "Where-Used Base Calendar";
                    begin
                        CalendarMgt.CreateWhereUsedEntries(Rec."Primary Key");
                        WhereUsedList.RunModal();
                        Clear(WhereUsedList);
                    end;
                }
            }
        }
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("&Maintain Base Calendar Changes")
                {
                    ApplicationArea = All;
                    Caption = '&Maintain Base Calendar Changes';
                    Tooltip = 'Maintain Base Calendar Changes';
                    Image = Calendar;
                    RunObject = Page "Base Calendar Changes";
                    RunPageLink = "Base Calendar Code" = FIELD("Primary Key");
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        CurrPage.KalenderSubform.Page.SetCalendarCode(Rec."Primary Key");
        CurrPage.KalenderSubform.Page.FashionSetCalendarCodeFilter(Rec."Primary Key", SalesmanPurchaserFilter_G);
    end;

    var
        SalesmanPurchaser_GT: Record "Salesperson/Purchaser";
        SalesmanPurchaserFilter_G: Code[10];
}

