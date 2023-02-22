/// <summary>
/// 
/// 
/// Modules: [stocktaking]
/// </summary>
report 5079285 "BET FN Area Difference List"
{
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/AreaDifferenceList.rdlc';
    Caption = 'Area Difference List';

    dataset
    {
        dataitem("Stockt. Shelf Protocol Header"; "BET FN Stock Shlf Prot Hdr")
        {
            column(Stockt__Shelf_Protocol_Header__No__; "No.")
            {
            }
            column(Stockt__Shelf_Protocol_Header_Description; Description)
            {
            }
            column(Stockt__Shelf_Protocol_Header__Creation_Date_; "Creation Date")
            {
            }
            column(FORMAT_WORKDATE_0_4_; Format(WorkDate(), 0, 4))
            {
            }
            column(Stockt__Shelf_Protocol_Header__Creation_Date_Caption; FieldCaption("Creation Date"))
            {
            }
            column(Stockt__Shelf_Protocol_Line_QuantityCaption; "Stockt. Shelf Protocol Line".FieldCaption(Quantity))
            {
            }
            column(Stockt__Shelf_Protocol_Line__Shelf_Bin_No__Caption; "Stockt. Shelf Protocol Line".FieldCaption("Shelf/Bin No."))
            {
            }
            column(Area_Difference_ListCaption; Area_Difference_ListCaptionLbl)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            dataitem("Stockt. Shelf Protocol Line"; "BET FN Stock Shlf Prot Ln")
            {
                CalcFields = Quantity;
                DataItemLink = "Document No." = FIELD("No.");
                column(Stockt__Shelf_Protocol_Line_Quantity; Quantity)
                {
                }
                column(Stockt__Shelf_Protocol_Line__Shelf_Bin_No__; "Shelf/Bin No.")
                {
                }
                column(Stockt__Shelf_Protocol_Line_Quantity_Control1117300003; Quantity)
                {
                }
                column(TotalCaption; TotalCaptionLbl)
                {
                }
                column(Stockt__Shelf_Protocol_Line_Document_No_; "Document No.")
                {
                }
                dataitem("Stockt. Shelf Protocol Entry"; "BET FN Stock Shlf Prot Ent")
                {
                    DataItemLink = "Document No." = FIELD("Document No."), "Shelf/Bin No." = FIELD("Shelf/Bin No.");
                    column(Stockt__Shelf_Protocol_Entry_Quantity; Quantity)
                    {
                    }
                    column(Stockt__Shelf_Protocol_Entry__Serial_No__; "Serial No.")
                    {
                    }
                    column(DoubleText_G; DoubleText_G)
                    {
                    }
                    column(Stockt__Shelf_Protocol_Entry_Document_No_; "Document No.")
                    {
                    }
                    column(Stockt__Shelf_Protocol_Entry_Line_No_; "Line No.")
                    {
                    }
                    column(Stockt__Shelf_Protocol_Entry_Shelf_Bin_No_; "Shelf/Bin No.")
                    {
                    }

                    trigger OnAfterGetRecord()
                    var
                        StocktakingAreaLines_LT: Record "BET FN Stock Shlf Prot Ent";
                        TimesInSameAreaTxt: Label ' times in the same area.';
                        TimesInDiffAreasTxt: Label ' times in different areas.';
                    begin
                        Clear(DoubleText_G);
                        Clear(DoubleIdentAreas_G);

                        // finde doppelte Einzelidentnummern im gleichen Fach
                        StocktakingAreaLines_LT.Reset();
                        StocktakingAreaLines_LT.SetCurrentKey("Document No.", "Shelf/Bin No.");
                        StocktakingAreaLines_LT.SetRange("Document No.", "Document No.");
                        StocktakingAreaLines_LT.SetRange("Shelf/Bin No.", "Shelf/Bin No.");
                        StocktakingAreaLines_LT.SetRange("Serial No.", "Serial No.");
                        if StocktakingAreaLines_LT.Find('-') then begin
                            if StocktakingAreaLines_LT.Count() > 1 then begin
                                DoubleText_G := Format(StocktakingAreaLines_LT.Count()) + TimesInSameAreaTxt;
                                Show_G := true;
                            end else begin  // doppelte Einzelidentnummern in unterschiedlichen Fächern
                                StocktakingAreaLines_LT.SetRange("Shelf/Bin No.");
                                if StocktakingAreaLines_LT.Find('-') then begin
                                    if StocktakingAreaLines_LT.Count() > 1 then begin
                                        DoubleText_G := Format(StocktakingAreaLines_LT.Count()) + TimesInDiffAreasTxt;
                                        Show_G := true;
                                        repeat
                                            DoubleIdentAreas_G := DoubleIdentAreas_G + ' ' + Format(StocktakingAreaLines_LT."Shelf/Bin No.");
                                        until StocktakingAreaLines_LT.Next() = 0;
                                        DoubleText_G := CopyStr(DoubleText_G + DoubleIdentAreas_G, 1, 100);
                                    end;
                                end
                            end;
                        end;

                        if ShowAllLines_G then
                            Show_G := true;
                    end;
                }

                trigger OnAfterGetRecord()
                begin
                    Show_G := false;
                end;
            }
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                group(Options)
                {
                    Caption = 'Options';
                    field(ShowAllLines; ShowAllLines_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Show all';
                        ToolTip = 'Specifies if all lines should be shown.';
                    }
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        DoubleText_G: Text[100];
        DoubleIdentAreas_G: Text[30];
        Show_G: Boolean;
        ShowAllLines_G: Boolean;
        Area_Difference_ListCaptionLbl: Label 'Area Difference List';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        TotalCaptionLbl: Label 'Total';
}

