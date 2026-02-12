/// <summary>
/// [nos]
/// Modules: 
/// </summary>
report 5079284 "BET FN NOS Proposal Fillment"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'NOS Proposal Fillment';
    ProcessingOnly = true;
    Extensible = true;
    Permissions = tabledata "BET FN Colours Assigned" = r,
                      tabledata "BET FN NOS Proposal Header" = r,
                      tabledata "BET FN NOS Proposal Line" = rmi,
                      tabledata "BET FN Size Runs Assigned" = r,
                      tabledata Item = r;

    dataset
    {
        dataitem("NOS Proposal Header"; "BET FN NOS Proposal Header")
        {
            DataItemTableView = sorting("No.");
            dataitem(Item; Item)
            {
                RequestFilterFields = "No.", "Item Category Code", "BET FN Season";

                trigger OnAfterGetRecord()
                var
                    ColoAssi_LT: Record "BET FN Colours Assigned";
                    NOPropLine_LT: Record "BET FN NOS Proposal Line";
                    SizeRunsAssi_LT: Record "BET FN Size Runs Assigned";
                begin
                    NOPropLine_LT.Reset();
                    NOPropLine_LT.SetRange("Document No.", "NOS Proposal Header"."No.");
                    NOPropLine_LT.SetRange("Item No.", Item."No.");
                    if NOPropLine_LT.IsEmpty() then begin
                        SizeRunsAssi_LT.Reset();
                        SizeRunsAssi_LT.SetRange("Item No.", Item."No.");
                        if SizeRunsAssi_LT.Find('-') then
                            repeat
                                ColoAssi_LT.SetRange("Item No.", Item."No.");
                                ColoAssi_LT.SetRange(ColoAssi_LT.NOS, true);
                                ColoAssi_LT.SetFilter("Restocking by", '%1', ColoAssi_LT."Restocking by"::"Keep in Stock Quantities");

                                if ColoAssi_LT.Find('-') then begin
                                    repeat
                                        if (SizeRunsAssi_LT."Size Run" <> NOPropLine_LT."Size Run") then begin
                                            NOPropLine_LT.Init();
                                            LineNo_G := LineNo_G + 10000;
                                            PosNo_G := PosNo_G + 1;
                                            NOPropLine_LT."Line No." := LineNo_G;
                                            NOPropLine_LT."Pos." := PosNo_G;
                                            NOPropLine_LT."Line Type" := NOPropLine_LT."Line Type"::Size;
                                            NOPropLine_LT."Document No." := "NOS Proposal Header"."No.";
                                            NOPropLine_LT."Item No." := Item."No.";
                                            NOPropLine_LT."Price Group" := "NOS Proposal Header"."Price Group";
                                            NOPropLine_LT.Insert();
                                            NOPropLine_LT.Validate("Item No.");
                                            NOPropLine_LT.Validate("Size Run", SizeRunsAssi_LT."Size Run");
                                            NOPropLine_LT.Modify();
                                        end;

                                        NOPropLine_LT.Init();
                                        LineNo_G := LineNo_G + 10000;
                                        PosNo_G := PosNo_G + 1;
                                        NOPropLine_LT."Line No." := LineNo_G;
                                        NOPropLine_LT."Pos." := PosNo_G;
                                        NOPropLine_LT."Line Type" := NOPropLine_LT."Line Type"::Quantity;
                                        NOPropLine_LT."Document No." := "NOS Proposal Header"."No.";
                                        NOPropLine_LT."Item No." := Item."No.";
                                        NOPropLine_LT.Colour := ColoAssi_LT."Colour Code";
                                        NOPropLine_LT."Price Group" := "NOS Proposal Header"."Price Group";
                                        NOPropLine_LT.Insert();
                                        NOPropLine_LT.Validate("Item No.", Item."No.");
                                        NOPropLine_LT.Validate(Colour, ColoAssi_LT."Colour Code");
                                        NOPropLine_LT."Size Run" := SizeRunsAssi_LT."Size Run";
                                        NOPropLine_LT.Description := ColoAssi_LT."Colour Code" + ' ' + ColoAssi_LT."Colour Description";
                                        NOPropLine_LT.Modify();
                                    until ColoAssi_LT.Next() = 0;

                                    NOPropLine_LT.Init();
                                    LineNo_G := LineNo_G + 10000;
                                    PosNo_G := PosNo_G + 1;
                                    NOPropLine_LT."Line No." := LineNo_G;
                                    NOPropLine_LT."Pos." := PosNo_G;
                                    NOPropLine_LT."Line Type" := NOPropLine_LT."Line Type"::Empty;
                                    NOPropLine_LT."Document No." := "NOS Proposal Header"."No.";
                                    NOPropLine_LT.Insert();

                                end;
                            until SizeRunsAssi_LT.Next() = 0;
                    end;

                    DialogMgt_GC.UpdateDialog(0);
                end;

                trigger OnPostDataItem()
                begin
                    DialogMgt_GC.CloseDialog();
                end;

                trigger OnPreDataItem()
                var
                    NOPropLine_LT: Record "BET FN NOS Proposal Line";
                begin
                    NOPropLine_LT.Reset();
                    NOPropLine_LT.SetRange("Document No.", "NOS Proposal Header"."No.");
                    if NOPropLine_LT.FindLast() then begin
                        LineNo_G := NOPropLine_LT."Line No." + 10000;
                        PosNo_G := NOPropLine_LT."Pos.";
                    end else begin
                        LineNo_G := 0;
                        PosNo_G := 0;
                    end;

                    SetRange("BET FN NOS", true);
                    //SetRange("BET FN Replenishment By", "BET FN Replenishment By"::"Keep in Stock Quantities");
                    // filter is useless since the field Replenishment by can be different on colour level
                    //SetFilter("BET FN Replenishment By", '%1|%2', "BET FN Replenishment By"::"Keep in Stock Quantities", "BET FN Replenishment By"::"Keep on Stock Quantities");
                    DialogMgt_GC.OpenDialog(Count(), GetNosItemLbl);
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

    labels
    {
    }

    var
        DialogMgt_GC: Codeunit "BET FN Dialog Mgt";
        LineNo_G: Integer;
        PosNo_G: Integer;
        GetNosItemLbl: Label 'Get NOS-Item ...                        ';
}

