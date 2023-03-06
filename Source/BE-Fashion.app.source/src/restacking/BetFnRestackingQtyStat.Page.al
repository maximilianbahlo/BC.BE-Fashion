/// <summary>
/// [restacking]
/// </summary>
page 5594121 "BET FN Restacking Qty. Stat."
{
    Caption = 'Restacking Qty. Statistics';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Worksheet;
    SourceTable = "BET FN Restacking Statistic";
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                IndentationColumn = Rec.Indentation;
                ShowAsTree = true;
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                    ApplicationArea = All;
                }
                field("Code"; Rec.Code)
                {
                    Visible = false;
                    ToolTip = 'Specifies the Code.';
                    ApplicationArea = All;
                }
                field(Grouping; Rec.Grouping)
                {
                    Visible = false;
                    ToolTip = 'Specifies the Grouping.';
                    ApplicationArea = All;
                }
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the Quantity.';
                    ApplicationArea = All;
                }
                field(InventoryOld; Rec."Inventory old")
                {
                    ToolTip = 'Specifies the Location Inventory old.';
                    ApplicationArea = All;
                }
                field(InventoryNew; Rec."Inventory new")
                {
                    ToolTip = 'Specifies the Location Inventory new.';
                    ApplicationArea = All;
                }
                field(ToLocationCount; Rec."No. of To-Locations")
                {
                    ToolTip = 'Specifies the No. of To-Locations.';
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("Functions Group")
            {
                Caption = 'Functions';
                action(EditQuantities)
                {
                    Caption = 'Edit Quantities';
                    Image = EditAdjustments;
                    ApplicationArea = All;
                    ToolTip = 'Edit Quantities.';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action EditQuantities2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;

                    trigger OnAction()
                    begin
                        EditQty();
                    end;
                }
                action("Calculate Values")
                {
                    Caption = 'Calculate Values';
                    ToolTip = 'Calculate Values.';
                    Image = Calculate;
                    ApplicationArea = All;

                    trigger OnAction()
                    begin
                        Calculate(DocumentNo_G, FromLocation_G);
                    end;
                }
            }
            group("<Action1117300008>")
            {
                Caption = 'Functions';
                ObsoleteState = Pending;
                ObsoleteReason = '#23233 - Pending removal - group will be replaced by new group Functions Group';
                ObsoleteTag = '21.4';
                Visible = false;
                Enabled = false;
                action(EditQuantities2)
                {
                    Caption = 'Edit Quantities';
                    Image = EditAdjustments;

                    ApplicationArea = All;
                    ToolTip = 'Edit Quantities.';

                    trigger OnAction()
                    begin
                        EditQty();
                    end;
                }
                action(Action71512)
                {
                    Caption = 'Calculate Values';
                    Image = Calculate;
                    ApplicationArea = All;
                    ToolTip = 'Calculate Values.';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Calculate Values';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;

                    trigger OnAction()
                    begin
                        Calculate(DocumentNo_G, FromLocation_G);
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(EditQuantities_Promoted; EditQuantities)
                {
                }
            }
        }
    }

    trigger OnOpenPage()
    var
        CalcValuesNow_Qst: Label 'Calculate values now?';
    begin
        if DocumentNo_G <> '' then
            if Confirm(CalcValuesNow_Qst, true) then
                Calculate(DocumentNo_G, FromLocation_G);
    end;

    var
        DocumentNo_G: Code[20];
        FromLocation_G: Boolean;

    procedure SetParameter(DocumentNo_P: Code[20]; FromLocation_P: Boolean)
    begin
        DocumentNo_G := DocumentNo_P;
        FromLocation_G := FromLocation_P;
    end;

    procedure Calculate(DocumentNo_P: Code[20]; FromLocation_P: Boolean)
    var
        RestackingInboundQuantity_LT: Record "BET FN Restacking Inbound";
        Dia_L: Dialog;
        CalcValues_Lbl: Label 'Calculate Values...\@1@@@@@@@@@@@@@@@@@@@@@@@@';
        TotalCount_L: Integer;
        ActCount_L: Integer;
        LastUpdate_L: DateTime;
    begin
        if DocumentNo_P = '' then
            exit;
        Rec.Reset();
        Rec.DeleteAll();
        RestackingInboundQuantity_LT.SetRange("Document No.", DocumentNo_P);
        RestackingInboundQuantity_LT.SetRange("To Ignore", false);
        // hier ev. weitere Filter einbauen
        if RestackingInboundQuantity_LT.FindSet() then begin
            Dia_L.Open(CalcValues_Lbl);
            TotalCount_L := RestackingInboundQuantity_LT.Count;
            LastUpdate_L := CurrentDateTime;
            repeat
                ActCount_L += 1;
                if (CurrentDateTime - LastUpdate_L) > 150 then begin
                    Dia_L.Update(1, Round((ActCount_L * TotalCount_L) / 10000, 1));
                    LastUpdate_L := CurrentDateTime;
                end;
                WriteEntry(RestackingInboundQuantity_LT, FromLocation_P);
            until RestackingInboundQuantity_LT.Next() = 0;
            Dia_L.Close();
        end;
    end;

    local procedure WriteEntry(InQty_PT: Record "BET FN Restacking Inbound"; FromLoc_P: Boolean)
    var
        OutQty_LT: Record "BET FN Restacking Outbound";
        ColToLoc_LT: Record "BET FN Restacking Col. To-Loc.";
        Loc1_L: Code[10];
        Loc2_L: Code[10];
        Col_L: Code[21];
        Des_L: array[3] of Text;
        Cod_L: array[3] of Code[50];
        TransQty_L: Decimal;
        Inv_L: array[3] of Decimal;
        From_Lbl: Label 'from';
        To_Lbl: Label 'to';
        Colour_Lbl: Label 'Colour';
    begin
        // Gruppierung erstellen
        if FromLoc_P then begin
            Loc1_L := InQty_PT."From-Location Code";
            Loc2_L := InQty_PT."To-Location Code";
        end else begin
            Loc2_L := InQty_PT."From-Location Code";
            Loc1_L := InQty_PT."To-Location Code";
        end;
        Col_L := InQty_PT."Item No. 2" + ' ' + InQty_PT.Colour;

        // Beschreibungen erstellen
        InQty_PT.CalcFields("From-Location Name", "To-Location Name", "Item Description", "Colour Description");
        if FromLoc_P then begin
            Des_L[1] := From_Lbl + ' ' + InQty_PT."From-Location Code" + ' ' + InQty_PT."From-Location Name";
            Des_L[2] := To_Lbl + ' ' + InQty_PT."To-Location Code" + ' ' + InQty_PT."To-Location Name";
        end else begin
            Des_L[2] := From_Lbl + ' ' + InQty_PT."From-Location Code" + ' ' + InQty_PT."From-Location Name";
            Des_L[1] := To_Lbl + ' ' + InQty_PT."To-Location Code" + ' ' + InQty_PT."To-Location Name";
        end;
        Des_L[3] := InQty_PT."Item No. 2" + ' ' +
                                InQty_PT."Item Description" + ' - ' +
                                Colour_Lbl + ' ' + InQty_PT.Colour + ' ' +
                                InQty_PT."Colour Description";

        // Codes erstellen
        if FromLoc_P then begin
            Cod_L[1] := InQty_PT."From-Location Code";
            Cod_L[2] := InQty_PT."To-Location Code";
        end else begin
            Cod_L[2] := InQty_PT."From-Location Code";
            Cod_L[1] := InQty_PT."To-Location Code";
        end;
        Cod_L[3] := InQty_PT."Item No. 2" + ' ' + InQty_PT.Colour;

        // Mengen berechnen
        TransQty_L := InQty_PT.Quantity;

        Clear(Inv_L);
        if FromLoc_P then begin
            OutQty_LT.SetCurrentKey("From-Location Code");
            OutQty_LT.SetRange("Document No.", InQty_PT."Document No.");
            OutQty_LT.SetRange("From-Location Code", InQty_PT."From-Location Code");
            if not OutQty_LT.IsEmpty then begin
                OutQty_LT.CalcSums(Inventory);
                Inv_L[1] := OutQty_LT.Inventory;

                OutQty_LT.SetRange("Item No.", InQty_PT."Item No.");
                OutQty_LT.SetRange(Colour, InQty_PT.Colour);
                if not OutQty_LT.FindFirst() then
                    Clear(OutQty_LT);
                Inv_L[2] := OutQty_LT.Inventory;
            end;
            ColToLoc_LT.SetCurrentKey("Item No.", Colour, Sequence);
            ColToLoc_LT.SetRange("Document No.", InQty_PT."Document No.");
            ColToLoc_LT.SetRange("To-Location Code", InQty_PT."To-Location Code");
            ColToLoc_LT.SetRange("Item No.", InQty_PT."Item No.");
            ColToLoc_LT.SetRange(Colour, InQty_PT.Colour);
            if not ColToLoc_LT.FindFirst() then
                Clear(ColToLoc_LT);
            Inv_L[3] := ColToLoc_LT.Inventory;
        end else begin
            ColToLoc_LT.SetCurrentKey("To-Location Code");
            ColToLoc_LT.SetRange("Document No.", InQty_PT."Document No.");
            ColToLoc_LT.SetRange("To-Location Code", InQty_PT."To-Location Code");
            if not ColToLoc_LT.IsEmpty then begin
                ColToLoc_LT.CalcSums(Inventory);
                Inv_L[1] := OutQty_LT.Inventory;

                ColToLoc_LT.SetRange("Item No.", InQty_PT."Item No.");
                ColToLoc_LT.SetRange(Colour, InQty_PT.Colour);
                if not ColToLoc_LT.FindFirst() then
                    Clear(ColToLoc_LT);
                Inv_L[3] := ColToLoc_LT.Inventory;
            end;
            OutQty_LT.SetCurrentKey("From-Location Code");
            OutQty_LT.SetRange("Document No.", InQty_PT."Document No.");
            OutQty_LT.SetRange("From-Location Code", InQty_PT."From-Location Code");
            OutQty_LT.SetRange("Item No.", InQty_PT."Item No.");
            OutQty_LT.SetRange(Colour, InQty_PT.Colour);
            if not OutQty_LT.FindFirst() then
                Clear(OutQty_LT);
            Inv_L[2] := OutQty_LT.Inventory;
        end;

        // Zeilen schreiben
        InsEntry(Rec.Grouping::"Item Colour", InQty_PT, Cod_L[3], Des_L[3], Loc1_L, Loc2_L, Col_L, Inv_L[3], TransQty_L, FromLoc_P);
        InsEntry(Rec.Grouping::"Location 2", InQty_PT, Cod_L[2], Des_L[2], Loc1_L, Loc2_L, '', Inv_L[2], TransQty_L, FromLoc_P);
        InsEntry(Rec.Grouping::"Location 1", InQty_PT, Cod_L[1], Des_L[1], Loc1_L, '', '', Inv_L[1], TransQty_L, FromLoc_P);
    end;

    procedure InsEntry(Grouping_P: Integer; InQty_PT: Record "BET FN Restacking Inbound"; Code_P: Code[50]; Description_P: Text; Loc1_P: Code[10]; Loc2_P: Code[10]; Col_P: Code[21]; Inv_P: Decimal; TransQty_P: Decimal; FromLoc_P: Boolean)
    var
        LocCount_L: Integer;
    begin
        if not Rec.Get(InQty_PT."Document No.", Loc1_P, Loc2_P, Col_P) then begin
            Rec.Init();
            Rec.Validate(Grouping, Grouping_P);
            Rec."Document No." := InQty_PT."Document No.";
            Rec."Location Code 1" := Loc1_P;
            Rec."Location Code 2" := Loc2_P;
            Rec."Item Colour" := Col_P;
            Rec.Code := Code_P;
            Rec.Description := Description_P;
            Rec."From-Location Code" := InQty_PT."From-Location Code";
            Rec."To-Location Code" := InQty_PT."To-Location Code";
            Rec."Item No." := InQty_PT."Item No.";
            Rec.Colour := InQty_PT.Colour;
            Rec."Inventory old" := Inv_P;

            if FromLoc_P and (Grouping_P = 1) then
                LocCount_L := CalcToLocationCount(InQty_PT."Document No.", Loc1_P);
            if (FromLoc_P = false) and (Grouping_P = 2) then
                LocCount_L := CalcToLocationCount(InQty_PT."Document No.", Loc2_P);
            Rec."No. of To-Locations" := LocCount_L;

            Rec.Validate(Quantity, TransQty_P);
            Rec.Insert();
        end else begin
            Rec.Validate(Quantity, Rec.Quantity + TransQty_P);
            Rec.Modify();
        end;
    end;

    procedure EditQty()
    var
        InQty_LT: Record "BET FN Restacking Inbound";
    begin
        InQty_LT.SetRange("Document No.", Rec."Document No.");
        case Rec.Grouping of
            Rec.Grouping::"Location 1":
                if Rec."Location Code 1" = Rec."From-Location Code" then
                    InQty_LT.SetRange("From-Location Code", Rec."Location Code 1")
                else
                    InQty_LT.SetRange("To-Location Code", Rec."Location Code 1");
            Rec.Grouping::"Location 2":
                begin
                    if Rec."Location Code 1" = Rec."From-Location Code" then
                        InQty_LT.SetRange("From-Location Code", Rec."Location Code 1")
                    else
                        InQty_LT.SetRange("To-Location Code", Rec."Location Code 1");
                    InQty_LT.SetRange("Item No.", Rec."Item No.");
                    InQty_LT.SetRange(Colour, Rec.Colour);
                end;
            Rec.Grouping::"Item Colour":
                begin
                    if Rec."Location Code 1" = Rec."From-Location Code" then begin
                        InQty_LT.SetRange("From-Location Code", Rec."Location Code 1");
                        InQty_LT.SetRange("To-Location Code", Rec."Location Code 2");
                    end else begin
                        InQty_LT.SetRange("From-Location Code", Rec."Location Code 2");
                        InQty_LT.SetRange("To-Location Code", Rec."Location Code 1");
                    end;
                    InQty_LT.SetRange("Item No.", Rec."Item No.");
                    InQty_LT.SetRange(Colour, Rec.Colour);
                end;
        end;
        Page.Run(Page::"BET FN Restacking edit Inbound", InQty_LT);
    end;

    procedure CalcToLocationCount(DocNo_P: Code[20]; FromLocationCode_P: Code[10]) return: Integer
    var
        RestackToLocCount_LQ: Query "BET FN Restack. To Loc. Count";
    begin
        RestackToLocCount_LQ.SetRange(DocNo_Filter, DocNo_P);
        RestackToLocCount_LQ.SetRange(FromLoc_Filter, FromLocationCode_P);
        RestackToLocCount_LQ.Open();
        if RestackToLocCount_LQ.Read() then
            return += 1;
        RestackToLocCount_LQ.Close();
    end;
}

