/// <summary>
/// Table BET FN Ext. Doc. Stat. Buffer (ID 5594135).
/// </summary>
table 5594135 "BET FN Ext. Doc. Stat. Buffer"
{
    Caption = 'Extended Document Statistics';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Brand" = r,
                      tabledata "BET FN Division" = r,
                      tabledata "BET FN Ext. Doc. Stat. Buffer" = r,
                      tabledata "BET FN Main Waregroup" = r,
                      tabledata "Item" = r,
                      tabledata "Item Category" = r,
                      tabledata "Location" = r;

    fields
    {
        field(10; "Group 1"; Code[20])
        {
            Caption = 'Group 1';
        }
        field(11; "Group 2"; Code[20])
        {
            Caption = 'Group 2';
        }
        field(12; "Group 3"; Code[20])
        {
            Caption = 'Group 3';
        }
        field(13; "Group 4"; Code[20])
        {
            Caption = 'Group 4';
        }
        field(14; "Group 5"; Code[20])
        {
            Caption = 'Group 5';
        }
        field(15; "Group 6"; Code[20])
        {
            Caption = 'Group 6';
        }
        field(20; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Quantity.';
        }
        field(21; Amount; Decimal)
        {
            Caption = 'Amount';
            ToolTip = 'Specifies the Amount.';
        }
        field(22; "Amount incl. VAT"; Decimal)
        {
            Caption = 'Amount incl. VAT';
            ToolTip = 'Specifies the Amount incl. VAT.';
        }
        field(100; "Source Doc. Type"; Option)
        {
            Caption = 'Source Doc. Type';
            OptionCaption = 'Purch. Invoice,Purch. Cr. Memo,Sales Invoice,Sales Cr. Memo,Purch. Order,Sales Order';
            OptionMembers = "Purch. Invoice","Purch. Cr. Memo","Sales Invoice","Sales Cr. Memo","Purch. Order","Sales Order";
            ToolTip = 'Specifies the Doc. Type.';
            trigger OnValidate()
            begin
                if "Source Doc. Type" <> xRec."Source Doc. Type" then
                    "Source Doc. No." := '';
            end;
        }
        field(101; "Source Doc. No."; Code[20])
        {
            Caption = 'Source Doc. No.';
            NotBlank = true;
            TableRelation = if ("Source Doc. Type" = const("Purch. Invoice")) "Purchase Header"."No." where("Document Type" = const(Invoice))
            else
            if ("Source Doc. Type" = const("Purch. Cr. Memo")) "Purchase Header"."No." where("Document Type" = const("Credit Memo"))
            else
            if ("Source Doc. Type" = const("Sales Invoice")) "Sales Header"."No." where("Document Type" = const(Invoice))
            else
            if ("Source Doc. Type" = const("Sales Cr. Memo")) "Sales Header"."No." where("Document Type" = const("Credit Memo"))
            else
            if ("Source Doc. Type" = const("Sales Order")) "Sales Header"."No." where("Document Type" = const(Order))
            else
            if ("Source Doc. Type" = const("Purch. Order")) "Purchase Header"."No." where("Document Type" = const(Order));
            ValidateTableRelation = true;
            ToolTip = 'Specifies the Doc. No..';
        }
        field(102; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location;
        }
        field(103; "Global Dimension 1 Code"; Code[20])
        {
            CaptionClass = '1,1,1';
            Caption = 'Global Dimension 1 Code';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
        }
        field(104; "Global Dimension 2 Code"; Code[20])
        {
            CaptionClass = '1,1,2';
            Caption = 'Global Dimension 2 Code';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
        }
        field(105; "Location Price Group"; Code[10])
        {
            Caption = 'Location Price Group';
            TableRelation = "Customer Price Group";
            ValidateTableRelation = false;
        }
        field(106; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            TableRelation = Vendor;
            ValidateTableRelation = true;
        }
        field(107; "Vendor Name"; Text[100])
        {
            Caption = 'Vendor Name';
        }
        field(200; "Total Qty. Item"; Decimal)
        {
            Caption = 'Total Quantity Item';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Item.';
        }
        field(201; "Total Amt. Item"; Decimal)
        {
            Caption = 'Total Amount Item';
            ToolTip = 'Specifies the Total Amount Item.';
        }
        field(202; "Total Amt. VAT Item"; Decimal)
        {
            Caption = 'Total Amount incl. VAT Item';
            ToolTip = 'Specifies the Total Amount incl. VAT Item.';
        }
        field(210; "Total Qty. other"; Decimal)
        {
            Caption = 'Total Quantity other';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Other.';
        }
        field(211; "Total Amt. other"; Decimal)
        {
            Caption = 'Total Amount other';
            ToolTip = 'Specifies the Total Amount other.';
        }
        field(212; "Total Amt. VAT other"; Decimal)
        {
            Caption = 'Total Amount incl. VAT other';
            ToolTip = 'Specifies the Total Amount incl. VAT other.';
        }
        field(220; "Total Qty. Doc."; Decimal)
        {
            Caption = 'Total Quantity Document';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Total Document.';
        }
        field(221; "Total Amt. Doc."; Decimal)
        {
            Caption = 'Total Amount Document';
            ToolTip = 'Specifies the Total Amount Document.';
        }
        field(222; "Total Amt. VAT Doc."; Decimal)
        {
            Caption = 'Total Amount incl. VAT Document';
            ToolTip = 'Specifies the Total Amount incl. VAT Document.';
        }
        field(1002; Indentation; Integer)
        {
            Caption = 'Indentation';
        }
        field(1003; Leveltext; Text[100])
        {
            Caption = 'Level';
            ToolTip = 'Specifies the Level.';
        }
    }

    keys
    {
        key(Key1; "Group 1", "Group 2", "Group 3", "Group 4", "Group 5", "Group 6")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    var
        DialogMgt_GC: Codeunit "BET FN Dialog Mgt";

    /// <summary>
    /// FillTempTable.
    /// </summary>
    /// <param name="SumBuffer_PTT">Temporary VAR Record "BET FN Ext. Doc. Stat. Buffer".</param>
    /// <param name="EDS_Buffer_PTT">Temporary VAR Record "BET FN Ext. Doc. Stat. Buffer".</param>
    /// <param name="Grouping_P">VAR array[6] of Option " ",Document,Location,Division,"Main Waregroup","Item Category",Item,Colour,Date,Brand.</param>
    /// <param name="ShowDialog_P">Boolean.</param>
    procedure FillTempTable(var SumBuffer_PTT: Record "BET FN Ext. Doc. Stat. Buffer" temporary; var EDS_Buffer_PTT: Record "BET FN Ext. Doc. Stat. Buffer" temporary; var Grouping_P: array[6] of Option " ",Document,Location,Division,"Main Waregroup","Item Category",Item,Colour,Date,Brand; ShowDialog_P: Boolean)
    var
        SaveFilters_LT: Record "BET FN Ext. Doc. Stat. Buffer";
    begin
        if SumBuffer_PTT."Source Doc. No." = '' then
            exit;

        ClearSumBuffer(SumBuffer_PTT);

        SaveFilters_LT.CopyFilters(EDS_Buffer_PTT);
        EDS_Buffer_PTT.Reset();
        EDS_Buffer_PTT.DeleteAll();
        EDS_Buffer_PTT.CopyFilters(SaveFilters_LT);

        case SumBuffer_PTT."Source Doc. Type" of
            "Source Doc. Type"::"Purch. Invoice":
                Query_PurchInv(SumBuffer_PTT, EDS_Buffer_PTT, Grouping_P, ShowDialog_P);
            "Source Doc. Type"::"Purch. Cr. Memo":
                Query_PurchCrM(SumBuffer_PTT, EDS_Buffer_PTT, Grouping_P, ShowDialog_P);
            "Source Doc. Type"::"Sales Invoice":
                Query_SalesInv(SumBuffer_PTT, EDS_Buffer_PTT, Grouping_P, ShowDialog_P);
            "Source Doc. Type"::"Sales Cr. Memo":
                Query_SalesCrM(SumBuffer_PTT, EDS_Buffer_PTT, Grouping_P, ShowDialog_P);
            "Source Doc. Type"::"Sales Order":
                Query_SalesOrder(SumBuffer_PTT, EDS_Buffer_PTT, Grouping_P, ShowDialog_P);
            "Source Doc. Type"::"Purch. Order":
                Query_PurchOrder(SumBuffer_PTT, EDS_Buffer_PTT, Grouping_P, ShowDialog_P);
        end;

        EDS_Buffer_PTT.Reset();
        EDS_Buffer_PTT.CopyFilters(SaveFilters_LT);
        if EDS_Buffer_PTT.FindSet() then;
    end;

    // SalesOrder

    /// <summary>
    /// Query_SalesOrder.
    /// </summary>
    /// <param name="SumBuffer_PTT">Temporary VAR Record "BET FN Ext. Doc. Stat. Buffer".</param>
    /// <param name="EDS_Buffer_PTT">Temporary VAR Record "BET FN Ext. Doc. Stat. Buffer".</param>
    /// <param name="Grouping_P">VAR array[6] of Option " ",Document,Location,Division,"Main Waregroup","Item Category",Item,Colour,Date,Brand.</param>
    /// <param name="ShowDialog_P">Boolean.</param>
    procedure Query_SalesOrder(var SumBuffer_PTT: Record "BET FN Ext. Doc. Stat. Buffer" temporary; var EDS_Buffer_PTT: Record "BET FN Ext. Doc. Stat. Buffer" temporary; var Grouping_P: array[6] of Option " ",Document,Location,Division,"Main Waregroup","Item Category",Item,Colour,Date,Brand; ShowDialog_P: Boolean)
    var
        EDS_SalesOrder_LQ: Query "BET FN EDS Sales Orders";
        CalcGroupingValues_Lbl: Label 'Calculate Grouping Values...';
    begin
        EDS_SalesOrder_LQ.SetRange(DocNo_Filter, SumBuffer_PTT."Source Doc. No.");
        if EDS_SalesOrder_LQ.Open() then begin
            Clear(DialogMgt_GC);
            if ShowDialog_P then
                DialogMgt_GC.OpenQueryDialog(CalcGroupingValues_Lbl);

            CheckGrouping(Grouping_P);
            while EDS_SalesOrder_LQ.Read() do begin
                if ShowDialog_P then
                    DialogMgt_GC.UpdateQueryDialogAsDonut(200);

                if EDS_SalesOrder_LQ.Type = EDS_SalesOrder_LQ.Type::Item then
                    WriteEntry_SalesOrder(EDS_SalesOrder_LQ, EDS_Buffer_PTT, Grouping_P, SumBuffer_PTT)
                else
                    AddSumBufferOther(SumBuffer_PTT, EDS_SalesOrder_LQ.Quantity, EDS_SalesOrder_LQ.Line_Amount, EDS_SalesOrder_LQ.Amount_Including_VAT);
            end;

            if ShowDialog_P then
                DialogMgt_GC.CloseQueryDialog();
        end;
    end;

    local procedure WriteEntry_SalesOrder(EDS_SalesOrder_PQ: Query "BET FN EDS Sales Orders"; var Buffer_PTT: Record "BET FN Ext. Doc. Stat. Buffer" temporary; Grouping_P: array[6] of Option " ",Document,Location,Division,"Main Waregroup","Item Category",Item,Colour,Date,Brand; var SumBuffer_PTT: Record "BET FN Ext. Doc. Stat. Buffer" temporary)
    var
        Brand_LT: Record "BET FN Brand";
        Division_LT: Record "BET FN Division";
        MainWaregroup_LT: Record "BET FN Main Waregroup";
        Item_LT: Record Item;
        ItemCategory_LT: Record "Item Category";
        Location_LT: Record Location;
        DocNo_L: Code[20];
        Groups_L: array[6] of Code[20];
        ItemNo_L: Code[20];
        Loop_L: Integer;
        Colour_Lbl: Label 'Colour';
        Description_Lbl: Label '%1 %2 %3', Comment = '%1 %2 %3';
        PstdShptNo_Lbl: Label 'Document No. %1', Comment = '%1 = Document No.';
        ShptDate_Lbl: Label 'Shipment Date';
        Descr_L: array[6] of Text;
    begin
        ItemNo_L := EDS_SalesOrder_PQ.ItemNo_2;
        if ItemNo_L = '' then
            ItemNo_L := EDS_SalesOrder_PQ.ItemNo;
        Location_LT.Code := EDS_SalesOrder_PQ.Location_Code;
        Location_LT."BET FN Global Dim 1 Code" := EDS_SalesOrder_PQ.Global_Dimension_1_Code;
        Location_LT."BET FN Global Dim 1 Code" := EDS_SalesOrder_PQ.Global_Dimension_2_Code;
        Location_LT."BET FN Location Price Group" := EDS_SalesOrder_PQ.Location_Price_Group;
        DocNo_L := EDS_SalesOrder_PQ.Document_No;

        // create grouping
        for Loop_L := 1 to ArrayLen(Grouping_P) do
            case Grouping_P[Loop_L] of
                Grouping_P::" ":
                    Groups_L[Loop_L] := '';
                Grouping_P::Document:
                    Groups_L[Loop_L] := CopyStr(GetEmpty(DocNo_L), 1, MaxStrLen(Groups_L[Loop_L]));
                Grouping_P::Location:
                    Groups_L[Loop_L] := CopyStr(GetEmpty(Location_LT.Code), 1, MaxStrLen(Groups_L[Loop_L]));
                Grouping_P::Division:
                    Groups_L[Loop_L] := CopyStr(GetEmpty(EDS_SalesOrder_PQ.Division), 1, MaxStrLen(Groups_L[Loop_L]));
                Grouping_P::"Main Waregroup":
                    Groups_L[Loop_L] := CopyStr(GetEmpty(EDS_SalesOrder_PQ.Main_Waregroup), 1, MaxStrLen(Groups_L[Loop_L]));
                Grouping_P::"Item Category":
                    Groups_L[Loop_L] := CopyStr(GetEmpty(EDS_SalesOrder_PQ.Item_Category_Code), 1, MaxStrLen(Groups_L[Loop_L]));
                Grouping_P::Item:
                    Groups_L[Loop_L] := CopyStr(GetEmpty(ItemNo_L), 1, MaxStrLen(Groups_L[Loop_L]));
                Grouping_P::Colour:
                    Groups_L[Loop_L] := CopyStr(GetEmpty(EDS_SalesOrder_PQ.Colour), 1, MaxStrLen(Groups_L[Loop_L]));
                Grouping_P::Date:
                    Groups_L[Loop_L] := CopyStr(GetEmpty(Format(EDS_SalesOrder_PQ.Shipment_Date)), 1, MaxStrLen(Groups_L[Loop_L]));
                Grouping_P::Brand:
                    Groups_L[Loop_L] := CopyStr(GetEmpty(EDS_SalesOrder_PQ.Brand), 1, MaxStrLen(Groups_L[Loop_L]));
            end;

        // create descriptions
        for Loop_L := 1 to ArrayLen(Grouping_P) do
            case Grouping_P[Loop_L] of
                Grouping_P::" ":
                    Descr_L[Loop_L] := '';
                Grouping_P::Document:
                    Descr_L[Loop_L] := StrSubstNo(PstdShptNo_Lbl, Groups_L[Loop_L]);                                                 // document total line
                Grouping_P::Location:
                    Descr_L[Loop_L] := CopyStr(StrSubstNo(Description_Lbl, Location_LT.TableCaption(), Groups_L[Loop_L], EDS_SalesOrder_PQ.Location_Name), 1, 250);     // location
                Grouping_P::Division:
                    Descr_L[Loop_L] := CopyStr(StrSubstNo(Description_Lbl, Division_LT.TableCaption(), Groups_L[Loop_L], EDS_SalesOrder_PQ.Division_Description), 1, 250);   // division
                Grouping_P::"Main Waregroup":
                    Descr_L[Loop_L] := CopyStr(StrSubstNo(Description_Lbl, MainWaregroup_LT.TableCaption(), Groups_L[Loop_L], EDS_SalesOrder_PQ.Main_Waregroup_Description), 1, 250); // main waregroup
                Grouping_P::"Item Category":
                    Descr_L[Loop_L] := CopyStr(StrSubstNo(Description_Lbl, ItemCategory_LT.TableCaption(), Groups_L[Loop_L], EDS_SalesOrder_PQ.Description), 1, 250); // item category
                Grouping_P::Item:
                    Descr_L[Loop_L] := CopyStr(StrSubstNo(Description_Lbl, Item_LT.TableCaption(), Groups_L[Loop_L], EDS_SalesOrder_PQ.Item_Description), 1, 250); // item
                Grouping_P::Colour:
                    Descr_L[Loop_L] := CopyStr(StrSubstNo(Description_Lbl, Colour_Lbl, Groups_L[Loop_L], EDS_SalesOrder_PQ.Colour_Description), 1, 250); // colour
                Grouping_P::Date:
                    Descr_L[Loop_L] := CopyStr(StrSubstNo(Description_Lbl, ShptDate_Lbl, Groups_L[Loop_L], ''), 1, 250);                                     // shipment date
                Grouping_P::Brand:
                    Descr_L[Loop_L] := CopyStr(StrSubstNo(Description_Lbl, Brand_LT.TableCaption(), Groups_L[Loop_L], ''), 1, 250);                                   // brand
            end;

        // write lines
        for Loop_L := ArrayLen(Groups_L) downto 1 do begin
            if Loop_L < ArrayLen(Groups_L) then
                Groups_L[Loop_L + 1] := '';
            if Groups_L[Loop_L] <> '' then
                InsEntry_SalesOrder(Loop_L, Buffer_PTT, EDS_SalesOrder_PQ, Descr_L[Loop_L], Groups_L, Location_LT, SumBuffer_PTT);
            if Grouping_P[Loop_L] = Grouping_P::Location then
                Clear(Location_LT); // do not display any information on storage location in higher-level groups
        end;
    end;

    local procedure InsEntry_SalesOrder(Indentation_P: Integer; var Buffer_PTT: Record "BET FN Ext. Doc. Stat. Buffer" temporary; EDS_SalesOrder_PQ: Query "BET FN EDS Sales Orders"; Description_P: Text; Groups_P: array[6] of Code[20]; Location_PT: Record Location; var SumBuffer_PTT: Record "BET FN Ext. Doc. Stat. Buffer" temporary)
    begin
        OnBeforeInsertBufferSalesOrder(Buffer_PTT, SumBuffer_PTT, EDS_SalesOrder_PQ);

        if not Buffer_PTT.Get(Groups_P[1], Groups_P[2], Groups_P[3], Groups_P[4], Groups_P[5], Groups_P[6]) then begin
            Buffer_PTT.Init();
            Buffer_PTT."Group 1" := Groups_P[1];
            Buffer_PTT."Group 2" := Groups_P[2];
            Buffer_PTT."Group 3" := Groups_P[3];
            Buffer_PTT."Group 4" := Groups_P[4];
            Buffer_PTT."Group 5" := Groups_P[5];
            Buffer_PTT."Group 6" := Groups_P[6];
            Buffer_PTT.Indentation := Indentation_P;
            Buffer_PTT.Leveltext := CopyStr(Description_P, 1, MaxStrLen(Buffer_PTT.Leveltext));

            Buffer_PTT."Location Code" := Location_PT.Code;
            Buffer_PTT."Global Dimension 1 Code" := Location_PT."BET FN Global Dim 1 Code";
            Buffer_PTT."Global Dimension 2 Code" := Location_PT."BET FN Global Dim 2 Code";
            Buffer_PTT."Location Price Group" := Location_PT."BET FN Location Price Group";

            Buffer_PTT.Quantity := EDS_SalesOrder_PQ.Quantity;
            Buffer_PTT.Amount := EDS_SalesOrder_PQ.Line_Amount;
            Buffer_PTT."Amount incl. VAT" := EDS_SalesOrder_PQ.Amount_Including_VAT;

            Buffer_PTT.Insert();
        end else begin
            Buffer_PTT.Quantity += EDS_SalesOrder_PQ.Quantity;
            Buffer_PTT.Amount += EDS_SalesOrder_PQ.Line_Amount;
            Buffer_PTT."Amount incl. VAT" += EDS_SalesOrder_PQ.Amount_Including_VAT;
            Buffer_PTT.Modify();
        end;

        OnAfterInsertBufferSalesOrder(Buffer_PTT);

        if Indentation_P = 1 then
            AddSumBufferItem(SumBuffer_PTT, EDS_SalesOrder_PQ.Quantity, EDS_SalesOrder_PQ.Line_Amount, EDS_SalesOrder_PQ.Amount_Including_VAT);
    end;

    // SalesCreditMemo
    /// <summary>
    /// Query_SalesCrM.
    /// </summary>
    /// <param name="SumBuffer_PTT">Temporary VAR Record "BET FN Ext. Doc. Stat. Buffer".</param>
    /// <param name="EDS_Buffer_PTT">Temporary VAR Record "BET FN Ext. Doc. Stat. Buffer".</param>
    /// <param name="Grouping_P">VAR array[6] of Option " ",Document,Location,Division,"Main Waregroup","Item Category",Item,Colour,Date,Brand.</param>
    /// <param name="ShowDialog_P">Boolean.</param>
    procedure Query_SalesCrM(var SumBuffer_PTT: Record "BET FN Ext. Doc. Stat. Buffer" temporary; var EDS_Buffer_PTT: Record "BET FN Ext. Doc. Stat. Buffer" temporary; var Grouping_P: array[6] of Option " ",Document,Location,Division,"Main Waregroup","Item Category",Item,Colour,Date,Brand; ShowDialog_P: Boolean)
    var
        EDS_SalesCrM_LQ: Query "BET FN EDS Sales Cr. Memos";
        CalcGroupingValues_Lbl: Label 'Calculate Grouping Values...';
    begin
        EDS_SalesCrM_LQ.SetRange(DocNo_Filter, SumBuffer_PTT."Source Doc. No.");
        if EDS_SalesCrM_LQ.Open() then begin
            Clear(DialogMgt_GC);
            if ShowDialog_P then
                DialogMgt_GC.OpenQueryDialog(CalcGroupingValues_Lbl);

            CheckGrouping(Grouping_P);
            while EDS_SalesCrM_LQ.Read() do begin
                if ShowDialog_P then
                    DialogMgt_GC.UpdateQueryDialogAsDonut(200);

                if EDS_SalesCrM_LQ.Type = EDS_SalesCrM_LQ.Type::Item then
                    WriteEntry_SalesCrM(EDS_SalesCrM_LQ, EDS_Buffer_PTT, Grouping_P, SumBuffer_PTT)
                else
                    AddSumBufferOther(SumBuffer_PTT, EDS_SalesCrM_LQ.Quantity, EDS_SalesCrM_LQ.Line_Amount, EDS_SalesCrM_LQ.Amount_Including_VAT);
            end;

            if ShowDialog_P then
                DialogMgt_GC.CloseQueryDialog();
        end;
    end;

    local procedure WriteEntry_SalesCrM(EDS_SalesCrM_PQ: Query "BET FN EDS Sales Cr. Memos"; var Buffer_PTT: Record "BET FN Ext. Doc. Stat. Buffer" temporary; Grouping_P: array[6] of Option " ",Document,Location,Division,"Main Waregroup","Item Category",Item,Colour,Date,Brand; var SumBuffer_PTT: Record "BET FN Ext. Doc. Stat. Buffer" temporary)
    var
        Brand_LT: Record "BET FN Brand";
        Division_LT: Record "BET FN Division";
        MainWaregroup_LT: Record "BET FN Main Waregroup";
        Item_LT: Record Item;
        ItemCategory_LT: Record "Item Category";
        Location_LT: Record Location;
        DocNo_L: Code[20];
        Groups_L: array[6] of Code[20];
        ItemNo_L: Code[20];
        Loop_L: Integer;
        Colour_Lbl: Label 'Colour';
        Description_Lbl: Label '%1 %2 %3', Comment = '%1 %2 %3';
        DueDate_Lbl: Label 'Due Date';
        PstdShptNo_Lbl: Label 'Return Rcpt. No. %1', Comment = '%1 = Return Receipt No.';
        Descr_L: array[6] of Text;
    begin
        ItemNo_L := EDS_SalesCrM_PQ.ItemNo_2;
        if ItemNo_L = '' then
            ItemNo_L := EDS_SalesCrM_PQ.ItemNo;
        Location_LT.Code := EDS_SalesCrM_PQ.Location_Code;
        Location_LT."BET FN Global Dim 1 Code" := EDS_SalesCrM_PQ.Global_Dimension_1_Code;
        Location_LT."BET FN Global Dim 2 Code" := EDS_SalesCrM_PQ.Global_Dimension_2_Code;
        Location_LT."BET FN Location Price Group" := EDS_SalesCrM_PQ.Location_Price_Group;
        DocNo_L := EDS_SalesCrM_PQ.Return_Receipt_No;

        // create grouping
        for Loop_L := 1 to ArrayLen(Grouping_P) do
            case Grouping_P[Loop_L] of
                Grouping_P::" ":
                    Groups_L[Loop_L] := '';
                Grouping_P::Document:
                    Groups_L[Loop_L] := CopyStr(GetEmpty(DocNo_L), 1, MaxStrLen(Groups_L[Loop_L]));
                Grouping_P::Location:
                    Groups_L[Loop_L] := CopyStr(GetEmpty(Location_LT.Code), 1, MaxStrLen(Groups_L[Loop_L]));
                Grouping_P::Division:
                    Groups_L[Loop_L] := CopyStr(GetEmpty(EDS_SalesCrM_PQ.Division), 1, MaxStrLen(Groups_L[Loop_L]));
                Grouping_P::"Main Waregroup":
                    Groups_L[Loop_L] := CopyStr(GetEmpty(EDS_SalesCrM_PQ.Main_Waregroup), 1, MaxStrLen(Groups_L[Loop_L]));
                Grouping_P::"Item Category":
                    Groups_L[Loop_L] := CopyStr(GetEmpty(EDS_SalesCrM_PQ.Item_Category_Code), 1, MaxStrLen(Groups_L[Loop_L]));
                Grouping_P::Item:
                    Groups_L[Loop_L] := CopyStr(GetEmpty(ItemNo_L), 1, MaxStrLen(Groups_L[Loop_L]));
                Grouping_P::Colour:
                    Groups_L[Loop_L] := CopyStr(GetEmpty(EDS_SalesCrM_PQ.Colour), 1, MaxStrLen(Groups_L[Loop_L]));
                Grouping_P::Date:
                    Groups_L[Loop_L] := CopyStr(GetEmpty(Format(EDS_SalesCrM_PQ.Due_Date)), 1, MaxStrLen(Groups_L[Loop_L]));
                Grouping_P::Brand:
                    Groups_L[Loop_L] := CopyStr(GetEmpty(EDS_SalesCrM_PQ.Brand), 1, MaxStrLen(Groups_L[Loop_L]));
            end;

        // create descriptions
        for Loop_L := 1 to ArrayLen(Grouping_P) do
            case Grouping_P[Loop_L] of
                Grouping_P::" ":
                    Descr_L[Loop_L] := '';
                Grouping_P::Document:
                    Descr_L[Loop_L] := StrSubstNo(PstdShptNo_Lbl, Groups_L[Loop_L]);                                                 // document total line
                Grouping_P::Location:
                    Descr_L[Loop_L] := CopyStr(StrSubstNo(Description_Lbl, Location_LT.TableCaption(), Groups_L[Loop_L], EDS_SalesCrM_PQ.Location_Name), 1, 250);     // location
                Grouping_P::Division:
                    Descr_L[Loop_L] := CopyStr(StrSubstNo(Description_Lbl, Division_LT.TableCaption(), Groups_L[Loop_L], EDS_SalesCrM_PQ.Division_Description), 1, 250);   // division
                Grouping_P::"Main Waregroup":
                    Descr_L[Loop_L] := CopyStr(StrSubstNo(Description_Lbl, MainWaregroup_LT.TableCaption(), Groups_L[Loop_L], EDS_SalesCrM_PQ.Main_Waregroup_Description), 1, 250); // main waregroup
                Grouping_P::"Item Category":
                    Descr_L[Loop_L] := CopyStr(StrSubstNo(Description_Lbl, ItemCategory_LT.TableCaption(), Groups_L[Loop_L], EDS_SalesCrM_PQ.Description), 1, 250); // item category
                Grouping_P::Item:
                    Descr_L[Loop_L] := CopyStr(StrSubstNo(Description_Lbl, Item_LT.TableCaption(), Groups_L[Loop_L], EDS_SalesCrM_PQ.Item_Description), 1, 250); // item
                Grouping_P::Colour:
                    Descr_L[Loop_L] := CopyStr(StrSubstNo(Description_Lbl, Colour_Lbl, Groups_L[Loop_L], EDS_SalesCrM_PQ.Colour_Description), 1, 250); // colour
                Grouping_P::Date:
                    Descr_L[Loop_L] := CopyStr(StrSubstNo(Description_Lbl, DueDate_Lbl, Groups_L[Loop_L], ''), 1, 250);                                     // due date
                Grouping_P::Brand:
                    Descr_L[Loop_L] := CopyStr(StrSubstNo(Description_Lbl, Brand_LT.TableCaption(), Groups_L[Loop_L], ''), 1, 250);                                   // brand
            end;

        // write lines
        for Loop_L := ArrayLen(Groups_L) downto 1 do begin
            if Loop_L < ArrayLen(Groups_L) then
                Groups_L[Loop_L + 1] := '';
            if Groups_L[Loop_L] <> '' then
                InsEntry_SalesCrM(Loop_L, Buffer_PTT, EDS_SalesCrM_PQ, Descr_L[Loop_L], Groups_L, Location_LT, SumBuffer_PTT);
            if Grouping_P[Loop_L] = Grouping_P::Location then
                Clear(Location_LT); // do not display any information on storage location in higher-level groups
        end;
    end;

    local procedure InsEntry_SalesCrM(Indentation_P: Integer; var Buffer_PTT: Record "BET FN Ext. Doc. Stat. Buffer" temporary; EDS_SalesCrM_PQ: Query "BET FN EDS Sales Cr. Memos"; Description_P: Text; Groups_P: array[6] of Code[20]; Location_PT: Record Location; var SumBuffer_PTT: Record "BET FN Ext. Doc. Stat. Buffer" temporary)
    begin
        OnBeforeInsertBufferSalesCreditMemo(Buffer_PTT, SumBuffer_PTT, EDS_SalesCrM_PQ);

        if not Buffer_PTT.Get(Groups_P[1], Groups_P[2], Groups_P[3], Groups_P[4], Groups_P[5], Groups_P[6]) then begin
            Buffer_PTT.Init();
            Buffer_PTT."Group 1" := Groups_P[1];
            Buffer_PTT."Group 2" := Groups_P[2];
            Buffer_PTT."Group 3" := Groups_P[3];
            Buffer_PTT."Group 4" := Groups_P[4];
            Buffer_PTT."Group 5" := Groups_P[5];
            Buffer_PTT."Group 6" := Groups_P[6];
            Buffer_PTT.Indentation := Indentation_P;
            Buffer_PTT.Leveltext := CopyStr(Description_P, 1, MaxStrLen(Buffer_PTT.Leveltext));

            Buffer_PTT."Location Code" := Location_PT.Code;
            Buffer_PTT."Global Dimension 1 Code" := Location_PT."BET FN Global Dim 1 Code";
            Buffer_PTT."Global Dimension 2 Code" := Location_PT."BET FN Global Dim 2 Code";
            Buffer_PTT."Location Price Group" := Location_PT."BET FN Location Price Group";

            Buffer_PTT.Quantity := EDS_SalesCrM_PQ.Quantity;
            Buffer_PTT.Amount := EDS_SalesCrM_PQ.Line_Amount;
            Buffer_PTT."Amount incl. VAT" := EDS_SalesCrM_PQ.Amount_Including_VAT;

            Buffer_PTT.Insert();
        end else begin
            Buffer_PTT.Quantity += EDS_SalesCrM_PQ.Quantity;
            Buffer_PTT.Amount += EDS_SalesCrM_PQ.Line_Amount;
            Buffer_PTT."Amount incl. VAT" += EDS_SalesCrM_PQ.Amount_Including_VAT;
            Buffer_PTT.Modify();
        end;

        OnAfterInsertBufferSalesCreditMemo(Buffer_PTT);

        if Indentation_P = 1 then
            AddSumBufferItem(SumBuffer_PTT, EDS_SalesCrM_PQ.Quantity, EDS_SalesCrM_PQ.Line_Amount, EDS_SalesCrM_PQ.Amount_Including_VAT);
    end;

    // SalesInvoice
    /// <summary>
    /// Query_SalesInv.
    /// </summary>
    /// <param name="SumBuffer_PTT">Temporary VAR Record "BET FN Ext. Doc. Stat. Buffer".</param>
    /// <param name="EDS_Buffer_PTT">Temporary VAR Record "BET FN Ext. Doc. Stat. Buffer".</param>
    /// <param name="Grouping_P">VAR array[6] of Option " ",Document,Location,Division,"Main Waregroup","Item Category",Item,Colour,Date,Brand.</param>
    /// <param name="ShowDialog_P">Boolean.</param>
    procedure Query_SalesInv(var SumBuffer_PTT: Record "BET FN Ext. Doc. Stat. Buffer" temporary; var EDS_Buffer_PTT: Record "BET FN Ext. Doc. Stat. Buffer" temporary; var Grouping_P: array[6] of Option " ",Document,Location,Division,"Main Waregroup","Item Category",Item,Colour,Date,Brand; ShowDialog_P: Boolean)
    var
        EDS_SalesInv_LQ: Query "BET FN EDS Sales Invoices";
        CalcGroupingValues_Lbl: Label 'Calculate Grouping Values...';
    begin
        EDS_SalesInv_LQ.SetRange(DocNo_Filter, SumBuffer_PTT."Source Doc. No.");
        if EDS_SalesInv_LQ.Open() then begin
            Clear(DialogMgt_GC);
            if ShowDialog_P then
                DialogMgt_GC.OpenQueryDialog(CalcGroupingValues_Lbl);

            CheckGrouping(Grouping_P);
            while EDS_SalesInv_LQ.Read() do begin
                if ShowDialog_P then
                    DialogMgt_GC.UpdateQueryDialogAsDonut(200);

                if EDS_SalesInv_LQ.Type = EDS_SalesInv_LQ.Type::Item then
                    WriteEntry_SalesInv(EDS_SalesInv_LQ, EDS_Buffer_PTT, Grouping_P, SumBuffer_PTT)
                else
                    AddSumBufferOther(SumBuffer_PTT, EDS_SalesInv_LQ.Quantity, EDS_SalesInv_LQ.Line_Amount, EDS_SalesInv_LQ.Amount_Including_VAT);
            end;

            if ShowDialog_P then
                DialogMgt_GC.CloseQueryDialog();
        end;
    end;

    local procedure WriteEntry_SalesInv(EDS_SalesInv_PQ: Query "BET FN EDS Sales Invoices"; var Buffer_PTT: Record "BET FN Ext. Doc. Stat. Buffer" temporary; Grouping_P: array[6] of Option " ",Document,Location,Division,"Main Waregroup","Item Category",Item,Colour,Date,Brand; var SumBuffer_PTT: Record "BET FN Ext. Doc. Stat. Buffer" temporary)
    var
        Brand_LT: Record "BET FN Brand";
        Division_LT: Record "BET FN Division";
        MainWaregroup_LT: Record "BET FN Main Waregroup";
        Item_LT: Record Item;
        ItemCategory_LT: Record "Item Category";
        Location_LT: Record Location;
        DocNo_L: Code[20];
        Groups_L: array[6] of Code[20];
        ItemNo_L: Code[20];
        Loop_L: Integer;
        Colour_Lbl: Label 'Colour';
        Description_Lbl: Label '%1 %2 %3', Comment = '%1 %2 %3';
        DueDate_Lbl: Label 'Due Date';
        PstdShptNo_Lbl: Label 'Pstd. Shpt. No. %1', Comment = '%1 = Posted Shipment No.';
        Descr_L: array[6] of Text;
    begin
        ItemNo_L := EDS_SalesInv_PQ.ItemNo_2;
        if ItemNo_L = '' then
            ItemNo_L := EDS_SalesInv_PQ.ItemNo;
        Location_LT.Code := EDS_SalesInv_PQ.Location_Code;
        Location_LT."BET FN Global Dim 1 Code" := EDS_SalesInv_PQ.Global_Dimension_1_Code;
        Location_LT."BET FN Global Dim 2 Code" := EDS_SalesInv_PQ.Global_Dimension_2_Code;
        Location_LT."BET FN Location Price Group" := EDS_SalesInv_PQ.Location_Price_Group;
        DocNo_L := EDS_SalesInv_PQ.Shipment_No;

        // create grouping
        for Loop_L := 1 to ArrayLen(Grouping_P) do
            case Grouping_P[Loop_L] of
                Grouping_P::" ":
                    Groups_L[Loop_L] := '';
                Grouping_P::Document:
                    Groups_L[Loop_L] := CopyStr(GetEmpty(DocNo_L), 1, MaxStrLen(Groups_L[Loop_L]));
                Grouping_P::Location:
                    Groups_L[Loop_L] := CopyStr(GetEmpty(Location_LT.Code), 1, MaxStrLen(Groups_L[Loop_L]));
                Grouping_P::Division:
                    Groups_L[Loop_L] := CopyStr(GetEmpty(EDS_SalesInv_PQ.Division), 1, MaxStrLen(Groups_L[Loop_L]));
                Grouping_P::"Main Waregroup":
                    Groups_L[Loop_L] := CopyStr(GetEmpty(EDS_SalesInv_PQ.Main_Waregroup), 1, MaxStrLen(Groups_L[Loop_L]));
                Grouping_P::"Item Category":
                    Groups_L[Loop_L] := CopyStr(GetEmpty(EDS_SalesInv_PQ.Item_Category_Code), 1, MaxStrLen(Groups_L[Loop_L]));
                Grouping_P::Item:
                    Groups_L[Loop_L] := CopyStr(GetEmpty(ItemNo_L), 1, MaxStrLen(Groups_L[Loop_L]));
                Grouping_P::Colour:
                    Groups_L[Loop_L] := CopyStr(GetEmpty(EDS_SalesInv_PQ.Colour), 1, MaxStrLen(Groups_L[Loop_L]));
                Grouping_P::Date:
                    Groups_L[Loop_L] := CopyStr(GetEmpty(Format(EDS_SalesInv_PQ.Due_Date)), 1, MaxStrLen(Groups_L[Loop_L]));
                Grouping_P::Brand:
                    Groups_L[Loop_L] := CopyStr(GetEmpty(EDS_SalesInv_PQ.Brand), 1, MaxStrLen(Groups_L[Loop_L]));
            end;

        // create descriptions
        for Loop_L := 1 to ArrayLen(Grouping_P) do
            case Grouping_P[Loop_L] of
                Grouping_P::" ":
                    Descr_L[Loop_L] := '';
                Grouping_P::Document:
                    Descr_L[Loop_L] := StrSubstNo(PstdShptNo_Lbl, Groups_L[Loop_L]);                                                 // document total line
                Grouping_P::Location:
                    Descr_L[Loop_L] := CopyStr(StrSubstNo(Description_Lbl, Location_LT.TableCaption(), Groups_L[Loop_L], EDS_SalesInv_PQ.Location_Name), 1, 250);     // location
                Grouping_P::Division:
                    Descr_L[Loop_L] := CopyStr(StrSubstNo(Description_Lbl, Division_LT.TableCaption(), Groups_L[Loop_L], EDS_SalesInv_PQ.Division_Description), 1, 250);   // division
                Grouping_P::"Main Waregroup":
                    Descr_L[Loop_L] := CopyStr(StrSubstNo(Description_Lbl, MainWaregroup_LT.TableCaption(), Groups_L[Loop_L], EDS_SalesInv_PQ.Main_Waregroup_Description), 1, 250); // main waregroup
                Grouping_P::"Item Category":
                    Descr_L[Loop_L] := CopyStr(StrSubstNo(Description_Lbl, ItemCategory_LT.TableCaption(), Groups_L[Loop_L], EDS_SalesInv_PQ.Description), 1, 250); // item category
                Grouping_P::Item:
                    Descr_L[Loop_L] := CopyStr(StrSubstNo(Description_Lbl, Item_LT.TableCaption(), Groups_L[Loop_L], EDS_SalesInv_PQ.Item_Description), 1, 250); // item
                Grouping_P::Colour:
                    Descr_L[Loop_L] := CopyStr(StrSubstNo(Description_Lbl, Colour_Lbl, Groups_L[Loop_L], EDS_SalesInv_PQ.Colour_Description), 1, 250); // colour
                Grouping_P::Date:
                    Descr_L[Loop_L] := CopyStr(StrSubstNo(Description_Lbl, DueDate_Lbl, Groups_L[Loop_L], ''), 1, 250);                                     //Lieferdatum
                Grouping_P::Brand:
                    Descr_L[Loop_L] := CopyStr(StrSubstNo(Description_Lbl, Brand_LT.TableCaption(), Groups_L[Loop_L], ''), 1, 250);                                   // Marke
            end;

        // write lines
        for Loop_L := ArrayLen(Groups_L) downto 1 do begin
            if Loop_L < ArrayLen(Groups_L) then
                Groups_L[Loop_L + 1] := '';
            if Groups_L[Loop_L] <> '' then
                InsEntry_SalesInv(Loop_L, Buffer_PTT, EDS_SalesInv_PQ, Descr_L[Loop_L], Groups_L, Location_LT, SumBuffer_PTT);
            if Grouping_P[Loop_L] = Grouping_P::Location then
                Clear(Location_LT); // do not display any information on storage location in higher-level groups
        end;
    end;

    local procedure InsEntry_SalesInv(Indentation_P: Integer; var Buffer_PTT: Record "BET FN Ext. Doc. Stat. Buffer" temporary; EDS_SalesInv_PQ: Query "BET FN EDS Sales Invoices"; Description_P: Text; Groups_P: array[6] of Code[20]; Location_PT: Record Location; var SumBuffer_PTT: Record "BET FN Ext. Doc. Stat. Buffer" temporary)
    begin
        OnBeforeInsertBufferSalesInvoice(Buffer_PTT, SumBuffer_PTT, EDS_SalesInv_PQ);

        if not Buffer_PTT.Get(Groups_P[1], Groups_P[2], Groups_P[3], Groups_P[4], Groups_P[5], Groups_P[6]) then begin
            Buffer_PTT.Init();
            Buffer_PTT."Group 1" := Groups_P[1];
            Buffer_PTT."Group 2" := Groups_P[2];
            Buffer_PTT."Group 3" := Groups_P[3];
            Buffer_PTT."Group 4" := Groups_P[4];
            Buffer_PTT."Group 5" := Groups_P[5];
            Buffer_PTT."Group 6" := Groups_P[6];
            Buffer_PTT.Indentation := Indentation_P;
            Buffer_PTT.Leveltext := CopyStr(Description_P, 1, MaxStrLen(Buffer_PTT.Leveltext));

            Buffer_PTT."Location Code" := Location_PT.Code;
            Buffer_PTT."Global Dimension 1 Code" := Location_PT."BET FN Global Dim 1 Code";
            Buffer_PTT."Global Dimension 2 Code" := Location_PT."BET FN Global Dim 2 Code";
            Buffer_PTT."Location Price Group" := Location_PT."BET FN Location Price Group";

            Buffer_PTT.Quantity := EDS_SalesInv_PQ.Quantity;
            Buffer_PTT.Amount := EDS_SalesInv_PQ.Line_Amount;
            Buffer_PTT."Amount incl. VAT" := EDS_SalesInv_PQ.Amount_Including_VAT;

            Buffer_PTT.Insert();
        end else begin
            Buffer_PTT.Quantity += EDS_SalesInv_PQ.Quantity;
            Buffer_PTT.Amount += EDS_SalesInv_PQ.Line_Amount;
            Buffer_PTT."Amount incl. VAT" += EDS_SalesInv_PQ.Amount_Including_VAT;
            Buffer_PTT.Modify();
        end;

        OnAfterInsertBufferSalesInvoice(Buffer_PTT);

        if Indentation_P = 1 then
            AddSumBufferItem(SumBuffer_PTT, EDS_SalesInv_PQ.Quantity, EDS_SalesInv_PQ.Line_Amount, EDS_SalesInv_PQ.Amount_Including_VAT);
    end;

    // PurchOrder
    /// <summary>
    /// Query_PurchOrder.
    /// </summary>
    /// <param name="SumBuffer_PTT">Temporary VAR Record "BET FN Ext. Doc. Stat. Buffer".</param>
    /// <param name="EDS_Buffer_PTT">Temporary VAR Record "BET FN Ext. Doc. Stat. Buffer".</param>
    /// <param name="Grouping_P">VAR array[6] of Option " ",Document,Location,Division,"Main Waregroup","Item Category",Item,Colour,Date,Brand.</param>
    /// <param name="ShowDialog_P">Boolean.</param>
    procedure Query_PurchOrder(var SumBuffer_PTT: Record "BET FN Ext. Doc. Stat. Buffer" temporary; var EDS_Buffer_PTT: Record "BET FN Ext. Doc. Stat. Buffer" temporary; var Grouping_P: array[6] of Option " ",Document,Location,Division,"Main Waregroup","Item Category",Item,Colour,Date,Brand; ShowDialog_P: Boolean)
    var
        EDS_PurchOrder_LQ: Query "BET FN EDS Purch. Orders";
        CalcGroupingValues_Lbl: Label 'Calculate Grouping Values...';
    begin
        EDS_PurchOrder_LQ.SetRange(DocNo_Filter, SumBuffer_PTT."Source Doc. No.");
        if EDS_PurchOrder_LQ.Open() then begin
            Clear(DialogMgt_GC);
            if ShowDialog_P then
                DialogMgt_GC.OpenQueryDialog(CalcGroupingValues_Lbl);

            CheckGrouping(Grouping_P);
            while EDS_PurchOrder_LQ.Read() do begin
                if ShowDialog_P then
                    DialogMgt_GC.UpdateQueryDialogAsDonut(200);

                if EDS_PurchOrder_LQ.Type = EDS_PurchOrder_LQ.Type::Item then
                    WriteEntry_PurchOrder(EDS_PurchOrder_LQ, EDS_Buffer_PTT, Grouping_P, SumBuffer_PTT)
                else
                    AddSumBufferOther(SumBuffer_PTT, EDS_PurchOrder_LQ.Quantity, EDS_PurchOrder_LQ.Line_Amount, EDS_PurchOrder_LQ.Amount_Including_VAT);
            end;

            if ShowDialog_P then
                DialogMgt_GC.CloseQueryDialog();
        end;
    end;

    local procedure WriteEntry_PurchOrder(EDS_PurchOrder_PQ: Query "BET FN EDS Purch. Orders"; var Buffer_PTT: Record "BET FN Ext. Doc. Stat. Buffer" temporary; Grouping_P: array[6] of Option " ",Document,Location,Division,"Main Waregroup","Item Category",Item,Colour,Date,Brand; var SumBuffer_PTT: Record "BET FN Ext. Doc. Stat. Buffer" temporary)
    var
        Brand_LT: Record "BET FN Brand";
        Division_LT: Record "BET FN Division";
        MainWaregroup_LT: Record "BET FN Main Waregroup";
        Item_LT: Record Item;
        ItemCategory_LT: Record "Item Category";
        Location_LT: Record Location;
        DocNo_L: Code[20];
        Groups_L: array[6] of Code[20];
        ItemNo_L: Code[20];
        Loop_L: Integer;
        Colour_Lbl: Label 'Colour';
        Description_Lbl: Label '%1 %2 %3', Comment = '%1 %2 %3';
        ReceiptDate_Lbl: Label 'Receipt Date';
        VendorShptNo_Lbl: Label 'Document No. %1', Comment = '%1 = Document No.';
        Descr_L: array[6] of Text;
    begin
        ItemNo_L := EDS_PurchOrder_PQ.ItemNo_2;
        if ItemNo_L = '' then
            ItemNo_L := EDS_PurchOrder_PQ.ItemNo;
        Location_LT.Code := EDS_PurchOrder_PQ.Location_Code;
        Location_LT."BET FN Global Dim 1 Code" := EDS_PurchOrder_PQ.Global_Dimension_1_Code;
        Location_LT."BET FN Global Dim 2 Code" := EDS_PurchOrder_PQ.Global_Dimension_2_Code;
        Location_LT."BET FN Location Price Group" := EDS_PurchOrder_PQ.Location_Price_Group;
        DocNo_L := EDS_PurchOrder_PQ.Document_No;

        // create grouping
        for Loop_L := 1 to ArrayLen(Grouping_P) do
            case Grouping_P[Loop_L] of
                Grouping_P::" ":
                    Groups_L[Loop_L] := '';
                Grouping_P::Document:
                    Groups_L[Loop_L] := CopyStr(GetEmpty(DocNo_L), 1, MaxStrLen(Groups_L[Loop_L]));
                Grouping_P::Location:
                    Groups_L[Loop_L] := CopyStr(GetEmpty(Location_LT.Code), 1, MaxStrLen(Groups_L[Loop_L]));
                Grouping_P::Division:
                    Groups_L[Loop_L] := CopyStr(GetEmpty(EDS_PurchOrder_PQ.Division), 1, MaxStrLen(Groups_L[Loop_L]));
                Grouping_P::"Main Waregroup":
                    Groups_L[Loop_L] := CopyStr(GetEmpty(EDS_PurchOrder_PQ.Main_Waregroup), 1, MaxStrLen(Groups_L[Loop_L]));
                Grouping_P::"Item Category":
                    Groups_L[Loop_L] := CopyStr(GetEmpty(EDS_PurchOrder_PQ.Item_Category_Code), 1, MaxStrLen(Groups_L[Loop_L]));
                Grouping_P::Item:
                    Groups_L[Loop_L] := CopyStr(GetEmpty(ItemNo_L), 1, MaxStrLen(Groups_L[Loop_L]));
                Grouping_P::Colour:
                    Groups_L[Loop_L] := CopyStr(GetEmpty(EDS_PurchOrder_PQ.Colour), 1, MaxStrLen(Groups_L[Loop_L]));
                Grouping_P::Date:
                    Groups_L[Loop_L] := CopyStr(GetEmpty(Format(EDS_PurchOrder_PQ.Shipping_Date)), 1, MaxStrLen(Groups_L[Loop_L]));
                Grouping_P::Brand:
                    Groups_L[Loop_L] := CopyStr(GetEmpty(EDS_PurchOrder_PQ.Brand), 1, MaxStrLen(Groups_L[Loop_L]));
            end;

        // create descriptions
        for Loop_L := 1 to ArrayLen(Grouping_P) do
            case Grouping_P[Loop_L] of
                Grouping_P::" ":
                    Descr_L[Loop_L] := '';
                Grouping_P::Document:
                    Descr_L[Loop_L] := StrSubstNo(VendorShptNo_Lbl, Groups_L[Loop_L]);                                                 // document total line
                Grouping_P::Location:
                    Descr_L[Loop_L] := CopyStr(StrSubstNo(Description_Lbl, Location_LT.TableCaption(), Groups_L[Loop_L], EDS_PurchOrder_PQ.Location_Name), 1, 250);     // location
                Grouping_P::Division:
                    Descr_L[Loop_L] := CopyStr(StrSubstNo(Description_Lbl, Division_LT.TableCaption(), Groups_L[Loop_L], EDS_PurchOrder_PQ.Division_Description), 1, 250);   // division
                Grouping_P::"Main Waregroup":
                    Descr_L[Loop_L] := CopyStr(StrSubstNo(Description_Lbl, MainWaregroup_LT.TableCaption(), Groups_L[Loop_L], EDS_PurchOrder_PQ.Main_Waregroup_Description), 1, 250); // main waregroup
                Grouping_P::"Item Category":
                    Descr_L[Loop_L] := CopyStr(StrSubstNo(Description_Lbl, ItemCategory_LT.TableCaption(), Groups_L[Loop_L], EDS_PurchOrder_PQ.Description), 1, 250); // item category
                Grouping_P::Item:
                    Descr_L[Loop_L] := CopyStr(StrSubstNo(Description_Lbl, Item_LT.TableCaption(), Groups_L[Loop_L], EDS_PurchOrder_PQ.Item_Description), 1, 250); // item
                Grouping_P::Colour:
                    Descr_L[Loop_L] := CopyStr(StrSubstNo(Description_Lbl, Colour_Lbl, Groups_L[Loop_L], EDS_PurchOrder_PQ.Colour_Description), 1, 250); // colour
                Grouping_P::Date:
                    Descr_L[Loop_L] := CopyStr(StrSubstNo(Description_Lbl, ReceiptDate_Lbl, Groups_L[Loop_L], ''), 1, 250);                                     // receipt date
                Grouping_P::Brand:
                    Descr_L[Loop_L] := CopyStr(StrSubstNo(Description_Lbl, Brand_LT.TableCaption(), Groups_L[Loop_L], ''), 1, 250);                                   // brand
            end;

        // write lines
        for Loop_L := ArrayLen(Groups_L) downto 1 do begin
            if Loop_L < ArrayLen(Groups_L) then
                Groups_L[Loop_L + 1] := '';
            if Groups_L[Loop_L] <> '' then
                InsEntry_PurchOrder(Loop_L, Buffer_PTT, EDS_PurchOrder_PQ, Descr_L[Loop_L], Groups_L, Location_LT, SumBuffer_PTT);
            if Grouping_P[Loop_L] = Grouping_P::Location then
                Clear(Location_LT); // do not display any information on storage location in higher-level groups
        end;
    end;

    local procedure InsEntry_PurchOrder(Indentation_P: Integer; var Buffer_PTT: Record "BET FN Ext. Doc. Stat. Buffer" temporary; EDS_PurchOrder_PQ: Query "BET FN EDS Purch. Orders"; Description_P: Text; Groups_P: array[6] of Code[20]; Location_PT: Record Location; var SumBuffer_PTT: Record "BET FN Ext. Doc. Stat. Buffer" temporary)
    begin
        OnBeforeInsertBufferPurchaseOrder(Buffer_PTT, SumBuffer_PTT, EDS_PurchOrder_PQ);

        if not Buffer_PTT.Get(Groups_P[1], Groups_P[2], Groups_P[3], Groups_P[4], Groups_P[5], Groups_P[6]) then begin
            Buffer_PTT.Init();
            Buffer_PTT."Group 1" := Groups_P[1];
            Buffer_PTT."Group 2" := Groups_P[2];
            Buffer_PTT."Group 3" := Groups_P[3];
            Buffer_PTT."Group 4" := Groups_P[4];
            Buffer_PTT."Group 5" := Groups_P[5];
            Buffer_PTT."Group 6" := Groups_P[6];
            Buffer_PTT.Indentation := Indentation_P;
            Buffer_PTT.Leveltext := CopyStr(Description_P, 1, MaxStrLen(Buffer_PTT.Leveltext));

            Buffer_PTT."Location Code" := Location_PT.Code;
            Buffer_PTT."Global Dimension 1 Code" := Location_PT."BET FN Global Dim 1 Code";
            Buffer_PTT."Global Dimension 2 Code" := Location_PT."BET FN Global Dim 2 Code";
            Buffer_PTT."Location Price Group" := Location_PT."BET FN Location Price Group";

            Buffer_PTT.Quantity := EDS_PurchOrder_PQ.Quantity;
            Buffer_PTT.Amount := EDS_PurchOrder_PQ.Line_Amount;
            Buffer_PTT."Amount incl. VAT" := EDS_PurchOrder_PQ.Amount_Including_VAT;

            Buffer_PTT.Insert();
        end else begin
            Buffer_PTT.Quantity += EDS_PurchOrder_PQ.Quantity;
            Buffer_PTT.Amount += EDS_PurchOrder_PQ.Line_Amount;
            Buffer_PTT."Amount incl. VAT" += EDS_PurchOrder_PQ.Amount_Including_VAT;
            Buffer_PTT.Modify();
        end;

        OnAfterInsertBufferPurchaseOrder(Buffer_PTT);

        if Indentation_P = 1 then
            AddSumBufferItem(SumBuffer_PTT, EDS_PurchOrder_PQ.Quantity, EDS_PurchOrder_PQ.Line_Amount, EDS_PurchOrder_PQ.Amount_Including_VAT);
    end;

    // PurchCreditMemo
    /// <summary>
    /// Query_PurchCrM.
    /// </summary>
    /// <param name="SumBuffer_PTT">Temporary VAR Record "BET FN Ext. Doc. Stat. Buffer".</param>
    /// <param name="EDS_Buffer_PTT">Temporary VAR Record "BET FN Ext. Doc. Stat. Buffer".</param>
    /// <param name="Grouping_P">VAR array[6] of Option " ",Document,Location,Division,"Main Waregroup","Item Category",Item,Colour,Date,Brand.</param>
    /// <param name="ShowDialog_P">Boolean.</param>
    procedure Query_PurchCrM(var SumBuffer_PTT: Record "BET FN Ext. Doc. Stat. Buffer" temporary; var EDS_Buffer_PTT: Record "BET FN Ext. Doc. Stat. Buffer" temporary; var Grouping_P: array[6] of Option " ",Document,Location,Division,"Main Waregroup","Item Category",Item,Colour,Date,Brand; ShowDialog_P: Boolean)
    var
        EDS_PurchCrM_LQ: Query "BET FN EDS Purch. Cr. Memos";
        CalcGroupingValues_Lbl: Label 'Calculate Grouping Values...';
    begin
        EDS_PurchCrM_LQ.SetRange(DocNo_Filter, SumBuffer_PTT."Source Doc. No.");
        if EDS_PurchCrM_LQ.Open() then begin
            Clear(DialogMgt_GC);
            if ShowDialog_P then
                DialogMgt_GC.OpenQueryDialog(CalcGroupingValues_Lbl);

            CheckGrouping(Grouping_P);
            while EDS_PurchCrM_LQ.Read() do begin
                if ShowDialog_P then
                    DialogMgt_GC.UpdateQueryDialogAsDonut(200);

                if EDS_PurchCrM_LQ.Type = EDS_PurchCrM_LQ.Type::Item then
                    WriteEntry_PurchCrMemo(EDS_PurchCrM_LQ, EDS_Buffer_PTT, Grouping_P, SumBuffer_PTT)
                else
                    AddSumBufferOther(SumBuffer_PTT, EDS_PurchCrM_LQ.Quantity, EDS_PurchCrM_LQ.Line_Amount, EDS_PurchCrM_LQ.Amount_Including_VAT);
            end;

            if ShowDialog_P then
                DialogMgt_GC.CloseQueryDialog();
        end;
    end;

    local procedure WriteEntry_PurchCrMemo(EDS_PurchCrM_PQ: Query "BET FN EDS Purch. Cr. Memos"; var Buffer_PTT: Record "BET FN Ext. Doc. Stat. Buffer" temporary; Grouping_P: array[6] of Option " ",Document,Location,Division,"Main Waregroup","Item Category",Item,Colour,Date,Brand; var SumBuffer_PTT: Record "BET FN Ext. Doc. Stat. Buffer" temporary)
    var
        Brand_LT: Record "BET FN Brand";
        Division_LT: Record "BET FN Division";
        MainWaregroup_LT: Record "BET FN Main Waregroup";
        Item_LT: Record Item;
        ItemCategory_LT: Record "Item Category";
        Location_LT: Record Location;
        DocNo_L: Code[20];
        Groups_L: array[6] of Code[20];
        ItemNo_L: Code[20];
        Loop_L: Integer;
        Colour_Lbl: Label 'Colour';
        Description_Lbl: Label '%1 %2 %3', Comment = '%1 %2 %3';
        DueDate_Lbl: Label 'Due Date';
        ReturnShptNo_Lbl: Label 'Return Shpt. No. %1', Comment = '%1 = Return Shipment No.';
        Descr_L: array[6] of Text;
    begin
        ItemNo_L := EDS_PurchCrM_PQ.ItemNo_2;
        if ItemNo_L = '' then
            ItemNo_L := EDS_PurchCrM_PQ.ItemNo;
        Location_LT.Code := EDS_PurchCrM_PQ.Location_Code;
        Location_LT."BET FN Global Dim 1 Code" := EDS_PurchCrM_PQ.Global_Dimension_1_Code;
        Location_LT."BET FN Global Dim 2 Code" := EDS_PurchCrM_PQ.Global_Dimension_2_Code;
        Location_LT."BET FN Location Price Group" := EDS_PurchCrM_PQ.Location_Price_Group;
        DocNo_L := EDS_PurchCrM_PQ.Return_Shipment_No;

        // create grouping
        for Loop_L := 1 to ArrayLen(Grouping_P) do
            case Grouping_P[Loop_L] of
                Grouping_P::" ":
                    Groups_L[Loop_L] := '';
                Grouping_P::Document:
                    Groups_L[Loop_L] := CopyStr(GetEmpty(DocNo_L), 1, MaxStrLen(Groups_L[Loop_L]));
                Grouping_P::Location:
                    Groups_L[Loop_L] := CopyStr(GetEmpty(Location_LT.Code), 1, MaxStrLen(Groups_L[Loop_L]));
                Grouping_P::Division:
                    Groups_L[Loop_L] := CopyStr(GetEmpty(EDS_PurchCrM_PQ.Division), 1, MaxStrLen(Groups_L[Loop_L]));
                Grouping_P::"Main Waregroup":
                    Groups_L[Loop_L] := CopyStr(GetEmpty(EDS_PurchCrM_PQ.Main_Waregroup), 1, MaxStrLen(Groups_L[Loop_L]));
                Grouping_P::"Item Category":
                    Groups_L[Loop_L] := CopyStr(GetEmpty(EDS_PurchCrM_PQ.Item_Category_Code), 1, MaxStrLen(Groups_L[Loop_L]));
                Grouping_P::Item:
                    Groups_L[Loop_L] := CopyStr(GetEmpty(ItemNo_L), 1, MaxStrLen(Groups_L[Loop_L]));
                Grouping_P::Colour:
                    Groups_L[Loop_L] := CopyStr(GetEmpty(EDS_PurchCrM_PQ.Colour), 1, MaxStrLen(Groups_L[Loop_L]));
                Grouping_P::Date:
                    Groups_L[Loop_L] := CopyStr(GetEmpty(Format(EDS_PurchCrM_PQ.Due_Date)), 1, MaxStrLen(Groups_L[Loop_L]));
                Grouping_P::Brand:
                    Groups_L[Loop_L] := CopyStr(GetEmpty(EDS_PurchCrM_PQ.Brand), 1, MaxStrLen(Groups_L[Loop_L]));
            end;

        // create descriptions
        for Loop_L := 1 to ArrayLen(Grouping_P) do
            case Grouping_P[Loop_L] of
                Grouping_P::" ":
                    Descr_L[Loop_L] := '';
                Grouping_P::Document:
                    Descr_L[Loop_L] := StrSubstNo(ReturnShptNo_Lbl, Groups_L[Loop_L]);                                                 // document total line
                Grouping_P::Location:
                    Descr_L[Loop_L] := CopyStr(StrSubstNo(Description_Lbl, Location_LT.TableCaption(), Groups_L[Loop_L], EDS_PurchCrM_PQ.Location_Name), 1, 250);     // location
                Grouping_P::Division:
                    Descr_L[Loop_L] := CopyStr(StrSubstNo(Description_Lbl, Division_LT.TableCaption(), Groups_L[Loop_L], EDS_PurchCrM_PQ.Division_Description), 1, 250);   // division
                Grouping_P::"Main Waregroup":
                    Descr_L[Loop_L] := CopyStr(StrSubstNo(Description_Lbl, MainWaregroup_LT.TableCaption(), Groups_L[Loop_L], EDS_PurchCrM_PQ.Main_Waregroup_Description), 1, 250); // main waregroup
                Grouping_P::"Item Category":
                    Descr_L[Loop_L] := CopyStr(StrSubstNo(Description_Lbl, ItemCategory_LT.TableCaption(), Groups_L[Loop_L], EDS_PurchCrM_PQ.Description), 1, 250); // item category
                Grouping_P::Item:
                    Descr_L[Loop_L] := CopyStr(StrSubstNo(Description_Lbl, Item_LT.TableCaption(), Groups_L[Loop_L], EDS_PurchCrM_PQ.Item_Description), 1, 250); // item
                Grouping_P::Colour:
                    Descr_L[Loop_L] := CopyStr(StrSubstNo(Description_Lbl, Colour_Lbl, Groups_L[Loop_L], EDS_PurchCrM_PQ.Colour_Description), 1, 250); // colour
                Grouping_P::Date:
                    Descr_L[Loop_L] := CopyStr(StrSubstNo(Description_Lbl, DueDate_Lbl, Groups_L[Loop_L], ''), 1, 250);                                     // due date
                Grouping_P::Brand:
                    Descr_L[Loop_L] := CopyStr(StrSubstNo(Description_Lbl, Brand_LT.TableCaption(), Groups_L[Loop_L], ''), 1, 250);                                   // brand
            end;

        // write lines
        for Loop_L := ArrayLen(Groups_L) downto 1 do begin
            if Loop_L < ArrayLen(Groups_L) then
                Groups_L[Loop_L + 1] := '';
            if Groups_L[Loop_L] <> '' then
                InsEntry_PurchCrMemo(Loop_L, Buffer_PTT, EDS_PurchCrM_PQ, Descr_L[Loop_L], Groups_L, Location_LT, SumBuffer_PTT);
            if Grouping_P[Loop_L] = Grouping_P::Location then
                Clear(Location_LT); // do not display any information on storage location in higher-level groups
        end;
    end;

    local procedure InsEntry_PurchCrMemo(Indentation_P: Integer; var Buffer_PTT: Record "BET FN Ext. Doc. Stat. Buffer" temporary; EDS_PurchCrM_PQ: Query "BET FN EDS Purch. Cr. Memos"; Description_P: Text; Groups_P: array[6] of Code[20]; Location_PT: Record Location; var SumBuffer_PTT: Record "BET FN Ext. Doc. Stat. Buffer" temporary)
    begin
        OnBeforeInsertBufferPurchaseCreditMemo(Buffer_PTT, SumBuffer_PTT, EDS_PurchCrM_PQ);

        if not Buffer_PTT.Get(Groups_P[1], Groups_P[2], Groups_P[3], Groups_P[4], Groups_P[5], Groups_P[6]) then begin
            Buffer_PTT.Init();
            Buffer_PTT."Group 1" := Groups_P[1];
            Buffer_PTT."Group 2" := Groups_P[2];
            Buffer_PTT."Group 3" := Groups_P[3];
            Buffer_PTT."Group 4" := Groups_P[4];
            Buffer_PTT."Group 5" := Groups_P[5];
            Buffer_PTT."Group 6" := Groups_P[6];
            Buffer_PTT.Indentation := Indentation_P;
            Buffer_PTT.Leveltext := CopyStr(Description_P, 1, MaxStrLen(Buffer_PTT.Leveltext));

            Buffer_PTT."Location Code" := Location_PT.Code;
            Buffer_PTT."Global Dimension 1 Code" := Location_PT."BET FN Global Dim 1 Code";
            Buffer_PTT."Global Dimension 2 Code" := Location_PT."BET FN Global Dim 2 Code";
            Buffer_PTT."Location Price Group" := Location_PT."BET FN Location Price Group";

            Buffer_PTT.Quantity := EDS_PurchCrM_PQ.Quantity;
            Buffer_PTT.Amount := EDS_PurchCrM_PQ.Line_Amount;
            Buffer_PTT."Amount incl. VAT" := EDS_PurchCrM_PQ.Amount_Including_VAT;

            Buffer_PTT.Insert();
        end else begin
            Buffer_PTT.Quantity += EDS_PurchCrM_PQ.Quantity;
            Buffer_PTT.Amount += EDS_PurchCrM_PQ.Line_Amount;
            Buffer_PTT."Amount incl. VAT" += EDS_PurchCrM_PQ.Amount_Including_VAT;
            Buffer_PTT.Modify();
        end;

        OnAfterInsertBufferPurchaseCreditMemo(Buffer_PTT);

        if Indentation_P = 1 then
            AddSumBufferItem(SumBuffer_PTT, EDS_PurchCrM_PQ.Quantity, EDS_PurchCrM_PQ.Line_Amount, EDS_PurchCrM_PQ.Amount_Including_VAT);
    end;

    // PurchInvoice
    /// <summary>
    /// Query_PurchInv.
    /// </summary>
    /// <param name="SumBuffer_PTT">Temporary VAR Record "BET FN Ext. Doc. Stat. Buffer".</param>
    /// <param name="EDS_Buffer_PTT">Temporary VAR Record "BET FN Ext. Doc. Stat. Buffer".</param>
    /// <param name="Grouping_P">VAR array[6] of Option " ",Document,Location,Division,"Main Waregroup","Item Category",Item,Colour,Date,Brand.</param>
    /// <param name="ShowDialog_P">Boolean.</param>
    procedure Query_PurchInv(var SumBuffer_PTT: Record "BET FN Ext. Doc. Stat. Buffer" temporary; var EDS_Buffer_PTT: Record "BET FN Ext. Doc. Stat. Buffer" temporary; var Grouping_P: array[6] of Option " ",Document,Location,Division,"Main Waregroup","Item Category",Item,Colour,Date,Brand; ShowDialog_P: Boolean)
    var
        EDS_PurchInv_LQ: Query "BET FN EDS Purch. Invoices";
        CalcGroupingValues_Lbl: Label 'Calculate Grouping Values...';
    begin
        EDS_PurchInv_LQ.SetRange(DocNo_Filter, SumBuffer_PTT."Source Doc. No.");
        if EDS_PurchInv_LQ.Open() then begin
            Clear(DialogMgt_GC);
            if ShowDialog_P then
                DialogMgt_GC.OpenQueryDialog(CalcGroupingValues_Lbl);

            CheckGrouping(Grouping_P);
            while EDS_PurchInv_LQ.Read() do begin
                if ShowDialog_P then
                    DialogMgt_GC.UpdateQueryDialogAsDonut(200);

                if EDS_PurchInv_LQ.Type = EDS_PurchInv_LQ.Type::Item then
                    WriteEntry_PurchInv(EDS_PurchInv_LQ, EDS_Buffer_PTT, Grouping_P, SumBuffer_PTT)
                else
                    AddSumBufferOther(SumBuffer_PTT, EDS_PurchInv_LQ.Quantity, EDS_PurchInv_LQ.Line_Amount, EDS_PurchInv_LQ.Amount_Including_VAT);
            end;

            if ShowDialog_P then
                DialogMgt_GC.CloseQueryDialog();
        end;
    end;

    local procedure WriteEntry_PurchInv(EDS_PurchInv_PQ: Query "BET FN EDS Purch. Invoices"; var Buffer_PTT: Record "BET FN Ext. Doc. Stat. Buffer" temporary; Grouping_P: array[6] of Option " ",Document,Location,Division,"Main Waregroup","Item Category",Item,Colour,Date,Brand; var SumBuffer_PTT: Record "BET FN Ext. Doc. Stat. Buffer" temporary)
    var
        Brand_LT: Record "BET FN Brand";
        Division_LT: Record "BET FN Division";
        MainWaregroup_LT: Record "BET FN Main Waregroup";
        Item_LT: Record Item;
        ItemCategory_LT: Record "Item Category";
        Location_LT: Record Location;
        DocNo_L: Code[20];
        Groups_L: array[6] of Code[20];
        ItemNo_L: Code[20];
        Loop_L: Integer;
        Colour_Lbl: Label 'Colour';
        Description_Lbl: Label '%1 %2 %3', Comment = '%1 %2 %3';
        DueDate_Lbl: Label 'Due Date';
        RcptNo_Lbl: Label 'Receipt No. %1', Comment = '%1 = Receipt No.';
        Descr_L: array[6] of Text;
    begin
        ItemNo_L := EDS_PurchInv_PQ.ItemNo_2;
        if ItemNo_L = '' then
            ItemNo_L := EDS_PurchInv_PQ.ItemNo;
        Location_LT.Code := EDS_PurchInv_PQ.Location_Code;
        Location_LT."BET FN Global Dim 1 Code" := EDS_PurchInv_PQ.Global_Dimension_1_Code;
        Location_LT."BET FN Global Dim 2 Code" := EDS_PurchInv_PQ.Global_Dimension_2_Code;
        Location_LT."BET FN Location Price Group" := EDS_PurchInv_PQ.Location_Price_Group;
        DocNo_L := EDS_PurchInv_PQ.Receipt_No;

        // create grouping
        for Loop_L := 1 to ArrayLen(Grouping_P) do
            case Grouping_P[Loop_L] of
                Grouping_P::" ":
                    Groups_L[Loop_L] := '';
                Grouping_P::Document:
                    Groups_L[Loop_L] := CopyStr(GetEmpty(DocNo_L), 1, MaxStrLen(Groups_L[Loop_L]));
                Grouping_P::Location:
                    Groups_L[Loop_L] := CopyStr(GetEmpty(Location_LT.Code), 1, MaxStrLen(Groups_L[Loop_L]));
                Grouping_P::Division:
                    Groups_L[Loop_L] := CopyStr(GetEmpty(EDS_PurchInv_PQ.Division), 1, MaxStrLen(Groups_L[Loop_L]));
                Grouping_P::"Main Waregroup":
                    Groups_L[Loop_L] := CopyStr(GetEmpty(EDS_PurchInv_PQ.Main_Waregroup), 1, MaxStrLen(Groups_L[Loop_L]));
                Grouping_P::"Item Category":
                    Groups_L[Loop_L] := CopyStr(GetEmpty(EDS_PurchInv_PQ.Item_Category_Code), 1, MaxStrLen(Groups_L[Loop_L]));
                Grouping_P::Item:
                    Groups_L[Loop_L] := CopyStr(GetEmpty(ItemNo_L), 1, MaxStrLen(Groups_L[Loop_L]));
                Grouping_P::Colour:
                    Groups_L[Loop_L] := CopyStr(GetEmpty(EDS_PurchInv_PQ.Colour), 1, MaxStrLen(Groups_L[Loop_L]));
                Grouping_P::Date:
                    Groups_L[Loop_L] := CopyStr(GetEmpty(Format(EDS_PurchInv_PQ.Due_Date)), 1, MaxStrLen(Groups_L[Loop_L]));
                Grouping_P::Brand:
                    Groups_L[Loop_L] := CopyStr(GetEmpty(EDS_PurchInv_PQ.Brand), 1, MaxStrLen(Groups_L[Loop_L]));
            end;

        // create descriptions
        for Loop_L := 1 to ArrayLen(Grouping_P) do
            case Grouping_P[Loop_L] of
                Grouping_P::" ":
                    Descr_L[Loop_L] := '';
                Grouping_P::Document:
                    Descr_L[Loop_L] := StrSubstNo(RcptNo_Lbl, Groups_L[Loop_L]);                                                 // document total line
                Grouping_P::Location:
                    Descr_L[Loop_L] := CopyStr(StrSubstNo(Description_Lbl, Location_LT.TableCaption(), Groups_L[Loop_L], EDS_PurchInv_PQ.Location_Name), 1, 250);     // location
                Grouping_P::Division:
                    Descr_L[Loop_L] := CopyStr(StrSubstNo(Description_Lbl, Division_LT.TableCaption(), Groups_L[Loop_L], EDS_PurchInv_PQ.Division_Description), 1, 250);   // division
                Grouping_P::"Main Waregroup":
                    Descr_L[Loop_L] := CopyStr(StrSubstNo(Description_Lbl, MainWaregroup_LT.TableCaption(), Groups_L[Loop_L], EDS_PurchInv_PQ.Main_Waregroup_Description), 1, 250); // main waregroup
                Grouping_P::"Item Category":
                    Descr_L[Loop_L] := CopyStr(StrSubstNo(Description_Lbl, ItemCategory_LT.TableCaption(), Groups_L[Loop_L], EDS_PurchInv_PQ.Description), 1, 250); // item category
                Grouping_P::Item:
                    Descr_L[Loop_L] := CopyStr(StrSubstNo(Description_Lbl, Item_LT.TableCaption(), Groups_L[Loop_L], EDS_PurchInv_PQ.Item_Description), 1, 250); // item
                Grouping_P::Colour:
                    Descr_L[Loop_L] := CopyStr(StrSubstNo(Description_Lbl, Colour_Lbl, Groups_L[Loop_L], EDS_PurchInv_PQ.Colour_Description), 1, 250); // colour
                Grouping_P::Date:
                    Descr_L[Loop_L] := CopyStr(StrSubstNo(Description_Lbl, DueDate_Lbl, Groups_L[Loop_L], ''), 1, 250);                                     // due date
                Grouping_P::Brand:
                    Descr_L[Loop_L] := CopyStr(StrSubstNo(Description_Lbl, Brand_LT.TableCaption(), Groups_L[Loop_L], ''), 1, 250);                                   // brand
            end;

        // write lines
        for Loop_L := ArrayLen(Groups_L) downto 1 do begin
            if Loop_L < ArrayLen(Groups_L) then
                Groups_L[Loop_L + 1] := '';
            if Groups_L[Loop_L] <> '' then
                InsEntry_PurchInv(Loop_L, Buffer_PTT, EDS_PurchInv_PQ, Descr_L[Loop_L], Groups_L, Location_LT, SumBuffer_PTT);
            if Grouping_P[Loop_L] = Grouping_P::Location then
                Clear(Location_LT); // do not display any information on storage location in higher-level groups
        end;
    end;

    local procedure InsEntry_PurchInv(Indentation_P: Integer; var Buffer_PTT: Record "BET FN Ext. Doc. Stat. Buffer" temporary; EDS_PurchInv_PQ: Query "BET FN EDS Purch. Invoices"; Description_P: Text; Groups_P: array[6] of Code[20]; Location_PT: Record Location; var SumBuffer_PTT: Record "BET FN Ext. Doc. Stat. Buffer" temporary)
    begin
        OnBeforeInsertBufferPurchaseInvoice(Buffer_PTT, SumBuffer_PTT, EDS_PurchInv_PQ);

        if not Buffer_PTT.Get(Groups_P[1], Groups_P[2], Groups_P[3], Groups_P[4], Groups_P[5], Groups_P[6]) then begin
            Buffer_PTT.Init();
            Buffer_PTT."Group 1" := Groups_P[1];
            Buffer_PTT."Group 2" := Groups_P[2];
            Buffer_PTT."Group 3" := Groups_P[3];
            Buffer_PTT."Group 4" := Groups_P[4];
            Buffer_PTT."Group 5" := Groups_P[5];
            Buffer_PTT."Group 6" := Groups_P[6];
            Buffer_PTT.Indentation := Indentation_P;
            Buffer_PTT.Leveltext := CopyStr(Description_P, 1, MaxStrLen(Buffer_PTT.Leveltext));

            Buffer_PTT."Location Code" := Location_PT.Code;
            Buffer_PTT."Global Dimension 1 Code" := Location_PT."BET FN Global Dim 1 Code";
            Buffer_PTT."Global Dimension 2 Code" := Location_PT."BET FN Global Dim 2 Code";
            Buffer_PTT."Location Price Group" := Location_PT."BET FN Location Price Group";

            Buffer_PTT.Quantity := EDS_PurchInv_PQ.Quantity;
            Buffer_PTT.Amount := EDS_PurchInv_PQ.Line_Amount;
            Buffer_PTT."Amount incl. VAT" := EDS_PurchInv_PQ.Amount_Including_VAT;

            Buffer_PTT.Insert();
        end else begin
            Buffer_PTT.Quantity += EDS_PurchInv_PQ.Quantity;
            Buffer_PTT.Amount += EDS_PurchInv_PQ.Line_Amount;
            Buffer_PTT."Amount incl. VAT" += EDS_PurchInv_PQ.Amount_Including_VAT;
            Buffer_PTT.Modify();
        end;

        OnAfterInsertBufferPurchaseInvoice(Buffer_PTT);

        if Indentation_P = 1 then
            AddSumBufferItem(SumBuffer_PTT, EDS_PurchInv_PQ.Quantity, EDS_PurchInv_PQ.Line_Amount, EDS_PurchInv_PQ.Amount_Including_VAT);
    end;

    // Misc
    local procedure GetEmpty(Input_P: Text): Text
    var
        Empty_Lbl: Label '<EMPTY>';
    begin
        if Input_P = '' then
            exit(Empty_Lbl)
        else
            exit(Input_P);
    end;

    /// <summary>
    /// CheckGrouping.
    /// </summary>
    /// <param name="Grouping_P">VAR array[6] of Option " ",Document,Location,Division,"Main Waregroup","Item Category",Item,Colour,Date,Brand.</param>
    procedure CheckGrouping(var Grouping_P: array[6] of Option " ",Document,Location,Division,"Main Waregroup","Item Category",Item,Colour,Date,Brand)
    var
        x: Integer;
        y: Integer;
    begin
        for x := 1 to ArrayLen(Grouping_P) do
            for y := x + 1 to ArrayLen(Grouping_P) do
                if Grouping_P[x] = Grouping_P[y] then
                    Grouping_P[y] := Grouping_P::" ";

        if CompressGrouping(Grouping_P) = 0 then
            GetDefaultGrouping(Grouping_P);
    end;

    /// <summary>
    /// CompressGrouping.
    /// </summary>
    /// <param name="Grouping_P">VAR array[6] of Option " ",Document,Location,Division,"Main Waregroup","Item Category",Item,Colour,Date,Brand.</param>
    /// <returns>Return variable return of type Integer.</returns>
    procedure CompressGrouping(var Grouping_P: array[6] of Option " ",Document,Location,Division,"Main Waregroup","Item Category",Item,Colour,Date,Brand) return: Integer
    var
        Loop_L: Integer;
    begin
        for Loop_L := 1 to ArrayLen(Grouping_P) do
            if Grouping_P[Loop_L] = Grouping_P::" " then
                Grouping_P[Loop_L] := GetNextGroup(Grouping_P, Loop_L + 1);

        for Loop_L := 1 to ArrayLen(Grouping_P) do
            if Grouping_P[Loop_L] <> Grouping_P::" " then
                return += 1;
    end;

    local procedure GetNextGroup(var Grouping_P: array[6] of Option " ",Document,Location,Division,"Main Waregroup","Item Category",Item,Colour,Date,Brand; Level_P: Integer) return: Integer
    begin
        if Level_P > ArrayLen(Grouping_P) then
            exit(0);

        if Grouping_P[Level_P] = Grouping_P::" " then
            Grouping_P[Level_P] := GetNextGroup(Grouping_P, Level_P + 1);

        return := Grouping_P[Level_P];
        Grouping_P[Level_P] := Grouping_P::" ";
    end;

    /// <summary>
    /// GetDefaultGrouping.
    /// </summary>
    /// <param name="Grouping_P">VAR array[6] of Option " ",Document,Location,Division,"Main Waregroup","Item Category",Item,Colour,Date,Brand.</param>
    procedure GetDefaultGrouping(var Grouping_P: array[6] of Option " ",Document,Location,Division,"Main Waregroup","Item Category",Item,Colour,Date,Brand)
    begin
        Clear(Grouping_P);
        Grouping_P[1] := Grouping_P::Item;
        Grouping_P[2] := Grouping_P::Colour;
        Grouping_P[3] := Grouping_P::" ";
        Grouping_P[4] := Grouping_P::" ";
        Grouping_P[5] := Grouping_P::" ";
        Grouping_P[6] := Grouping_P::" ";
    end;

    /// <summary>
    /// ClearSumBuffer.
    /// </summary>
    /// <param name="SumBuffer_PTT">Temporary VAR Record "BET FN Ext. Doc. Stat. Buffer".</param>
    procedure ClearSumBuffer(var SumBuffer_PTT: Record "BET FN Ext. Doc. Stat. Buffer" temporary)
    begin
        SumBuffer_PTT."Total Qty. Item" := 0;
        SumBuffer_PTT."Total Amt. Item" := 0;
        SumBuffer_PTT."Total Amt. VAT Item" := 0;
        SumBuffer_PTT."Total Qty. other" := 0;
        SumBuffer_PTT."Total Amt. other" := 0;
        SumBuffer_PTT."Total Amt. VAT other" := 0;
        SumBuffer_PTT."Total Qty. Doc." := 0;
        SumBuffer_PTT."Total Amt. Doc." := 0;
        SumBuffer_PTT."Total Amt. VAT Doc." := 0;

        OnAfterClearSumBuffer(SumBuffer_PTT);
    end;

    local procedure AddSumBufferItem(var SumBuffer_PTT: Record "BET FN Ext. Doc. Stat. Buffer" temporary; Quantity_P: Decimal; Amount_P: Decimal; AmountInclVat_P: Decimal)
    begin
        SumBuffer_PTT."Total Qty. Item" += Quantity_P;
        SumBuffer_PTT."Total Amt. Item" += Amount_P;
        SumBuffer_PTT."Total Amt. VAT Item" += AmountInclVat_P;
        SumBuffer_PTT."Total Qty. Doc." += Quantity_P;
        SumBuffer_PTT."Total Amt. Doc." += Amount_P;
        SumBuffer_PTT."Total Amt. VAT Doc." += AmountInclVat_P;

        OnAfterAddSumBufferItem(SumBuffer_PTT);
    end;

    local procedure AddSumBufferOther(var SumBuffer_PTT: Record "BET FN Ext. Doc. Stat. Buffer" temporary; Quantity_P: Decimal; Amount_P: Decimal; AmountInclVat_P: Decimal)
    begin
        SumBuffer_PTT."Total Qty. other" += Quantity_P;
        SumBuffer_PTT."Total Amt. other" += Amount_P;
        SumBuffer_PTT."Total Amt. VAT other" += AmountInclVat_P;
        SumBuffer_PTT."Total Qty. Doc." += Quantity_P;
        SumBuffer_PTT."Total Amt. Doc." += Amount_P;
        SumBuffer_PTT."Total Amt. VAT Doc." += AmountInclVat_P;

        OnAfterSumBufferOther(SumBuffer_PTT);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInsertBufferPurchaseCreditMemo(var Buffer: Record "BET FN Ext. Doc. Stat. Buffer" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInsertBufferPurchaseInvoice(var Buffer: Record "BET FN Ext. Doc. Stat. Buffer" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInsertBufferPurchaseOrder(var Buffer: Record "BET FN Ext. Doc. Stat. Buffer" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInsertBufferSalesCreditMemo(var Buffer: Record "BET FN Ext. Doc. Stat. Buffer" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInsertBufferSalesInvoice(var Buffer: Record "BET FN Ext. Doc. Stat. Buffer" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInsertBufferSalesOrder(var Buffer: Record "BET FN Ext. Doc. Stat. Buffer" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterClearSumBuffer(var SumBuffer: Record "BET FN Ext. Doc. Stat. Buffer" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterAddSumBufferItem(var SumBuffer: Record "BET FN Ext. Doc. Stat. Buffer" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterSumBufferOther(var SumBuffer: Record "BET FN Ext. Doc. Stat. Buffer" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertBufferPurchaseCreditMemo(var Buffer: Record "BET FN Ext. Doc. Stat. Buffer" temporary; var SumBuffer: Record "BET FN Ext. Doc. Stat. Buffer" temporary; PurchCrMemo: Query "BET FN EDS Purch. Cr. Memos")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertBufferPurchaseOrder(var Buffer: Record "BET FN Ext. Doc. Stat. Buffer" temporary; var SumBuffer: Record "BET FN Ext. Doc. Stat. Buffer" temporary; PurchOrder: Query "BET FN EDS Purch. Orders")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertBufferSalesInvoice(var Buffer: Record "BET FN Ext. Doc. Stat. Buffer" temporary; var SumBuffer: Record "BET FN Ext. Doc. Stat. Buffer" temporary; SalesInvoice: Query "BET FN EDS Sales Invoices")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertBufferSalesCreditMemo(var Buffer: Record "BET FN Ext. Doc. Stat. Buffer" temporary; var SumBuffer: Record "BET FN Ext. Doc. Stat. Buffer" temporary; SalesCrMemo: Query "BET FN EDS Sales Cr. Memos")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertBufferSalesOrder(var Buffer: Record "BET FN Ext. Doc. Stat. Buffer" temporary; var SumBuffer: Record "BET FN Ext. Doc. Stat. Buffer" temporary; SalesOrder: Query "BET FN EDS Sales Orders")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertBufferPurchaseInvoice(var Buffer: Record "BET FN Ext. Doc. Stat. Buffer" temporary; var SumBuffer: Record "BET FN Ext. Doc. Stat. Buffer" temporary; PurchInvoice: Query "BET FN EDS Purch. Invoices")
    begin
    end;
}

