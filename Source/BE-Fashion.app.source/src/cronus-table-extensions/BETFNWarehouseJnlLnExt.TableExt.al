/// <summary>
/// [cronus-table-extensions]
/// Modules:
/// </summary>
tableextension 5232683 "BET FN Warehouse Jnl Ln Ext" extends "Warehouse Journal Line"
{
    // Fashion Key:
    // key(Key2; "Item No.", "Location Code", "Entry Type", "From Bin Type Code", "Variant Code", "Unit of Measure Code")
    // {
    //     MaintainSIFTIndex = false;
    //     SumIndexFields = "Qty. (Absolute, Base)", "Qty. (Absolute)";
    // }

    // Fashion WHS
    // 
    // BEDAV USC 15.10.15 Anpassungen an neues Farbdatenmodell
    // BEDAV CLI 06.04.16 Prüfung Lagermitarbeiter
    // BEDAV TK 18.04.2016 Standard wieder hergestellt Ticket 554
    // beterna USC 01.03.2018 - #1074 Code10 => Code20 bei Item Category Code
    // beterna CLI 21.03.19 Code-Isolierung: - FN-Events OnBeforeCheckTemplateName_FN und OnBeforeCheckName_FN eingefügt
    //                                       - FN-Code in COD5079433 ausgelagert
    // beterna CLI 15.05.19 Code-Isolierung: - FN-Events vom 21.03.19 durch Standard-Events aus zukünftigem Release ersetzt
    //                                       - Fkt. "CheckTemplateName", "FindExistingBatch" und "IsWarehouseEmployeeLocationDirectPutAwayAndPick" aus zukünftigem Release eingefügt
    // beterna CLI 31.07.19 Code-Isolierung: - FN-Funktionen in COD5079412 "Whse.-Jnl.-Line Functions" ausgelagert, Funktionsaufrufe angepasst:
    //                                             - VerifyFashionAttributes_FN
    //                                             - GetItemVariant_FN
    //                                       - FN-Funktion SetPhysInvtEntered_FN wegen Nichtverwendung gelöscht
    // beterna KWE 26.08.2019 - "OnBeforeGetLocation_FN" angelegt
    // beterna KWE 27.08.2019 - Whse. Document Type - OnValidate() in COD5407786 ausgelagert
    // beterna KWE 07.01.2020 - Event aus bc15cu2 übernommen

    fields
    {
        field(5232650; "BET FN Vendor Item No"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Item No.';
            TableRelation = Item."Vendor Item No.";
            ObsoleteState = Pending;
            ObsoleteReason = '#29271 Pending removal - field will be replaced with field BET FN Vendor Item No 50';
            ObsoleteTag = '23.1';
        }
        field(5232655; "BET FN Vendor Item No 50"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Item No.';
        }
        field(5232651; "BET FN EAN"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN Code';
            ToolTip = 'Specifies the EAN.';
            trigger OnValidate()
            var
                EAN_LT: Record "BET FN EAN";
            begin
                // Fashion WHS...
                if "BET FN EAN" <> '' then begin
                    if EAN_LT.Get("BET FN EAN") then begin
                        Validate("Item No.", EAN_LT."Item No.");
                        Validate("Variant Code", EAN_LT."Variant Code");
                    end;
                end else begin
                    Validate("Variant Code", '');
                    Validate("Item No.", '');
                end;
                // ...Fashion WHS
            end;
        }
        field(5232652; "BET FN Item Category Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Category Code';
            TableRelation = "Item Category";
            ToolTip = 'Specifies the Item Category Code.';
        }
        field(5232653; "BET FN Item Ledger Entry No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Item Ledger Entry No.';
            TableRelation = "Item Ledger Entry";
        }
        field(5232654; "BET FN Item No 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No. 2';
            ToolTip = 'Specifies the Item No. 2.';
            trigger OnLookup()
            var
                Item_LT: Record Item;
            begin
                // Fashion WHS...
                if "Item No." <> '' then
                    Item_LT.Get("Item No.");

                if Page.RunModal(0, Item_LT) = Action::LookupOK then
                    Validate("BET FN Item No 2", Item_LT."No. 2");
                // ...Fashion WHS
            end;

            trigger OnValidate()
            var
                Item_LT: Record Item;
                NoIsNotUniqueErr: Label 'No. 2 is not unique.';
            begin
                // Fashion WHS...
                if "BET FN Item No 2" <> '' then begin
                    Item_LT.Reset();
                    Item_LT.SetCurrentKey("No. 2");
                    Item_LT.SetRange("No. 2", "BET FN Item No 2");
                    if Item_LT.Find('-') and (Item_LT.Next() = 0) then
                        Validate("Item No.", Item_LT."No.")
                    else
                        Error(NoIsNotUniqueErr);
                end;
                // ...Fashion WHS
            end;
        }
        field(5232660; "BET FN Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Size Run.';
            trigger OnValidate()
            var
                WhseJnlLineFunctions_LC: Codeunit "BET FN Warehouse Jnl Ln Funcs";
            begin
                // Fashion WHS...
                WhseJnlLineFunctions_LC.VerifyFashionAttributes_FN(Rec, FieldNo("BET FN Size Run"));
                // ...Fashion WHS
            end;
        }
        field(5232661; "BET FN Size"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("BET FN Size Run"));
            ToolTip = 'Specifies the Size.';
            trigger OnValidate()
            var
                WhseJnlLineFunctions_LC: Codeunit "BET FN Warehouse Jnl Ln Funcs";
            begin
                // Fashion WHS...
                WhseJnlLineFunctions_LC.VerifyFashionAttributes_FN(Rec, FieldNo("BET FN Size"));
                // ...Fashion WHS
            end;
        }
        field(5232662; "BET FN Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour.';
            trigger OnValidate()
            var
                WhseJnlLineFunctions_LC: Codeunit "BET FN Warehouse Jnl Ln Funcs";
            begin
                // Fashion WHS...
                WhseJnlLineFunctions_LC.VerifyFashionAttributes_FN(Rec, FieldNo("BET FN Colour"));
                // ...Fashion WHS
            end;
        }
        field(5232670; "BET FN From Item Journal Line"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'From Item Journal Line';
        }
        field(5232671; "BET FN Container No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Container No.';
        }
    }

    keys
    {
    }
}
