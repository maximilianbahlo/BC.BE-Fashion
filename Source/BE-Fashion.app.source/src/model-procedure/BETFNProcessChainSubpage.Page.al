/// <summary>
/// [model-procedure]
/// Modules: 
/// </summary>
page 5232648 "BET FN Process Chain Subpage"
{
    // BEDAV NKD LOS 20.07.12 Create Object
    // BEDAV NKD LOS 24.07.12 Show "Create Check Document","Check Document No." + Aktion Erzeuge / Anzeige Prüfbeleg
    // BEDAV LW 23042013 neues Feld Umsetzung > für Anzeige von Procedure Status
    // BEDAV LW 25042013 neue Funktion "Copy Status Color" zum Laden der Status Bilder

    Caption = 'Lines';
    DataCaptionExpression = ProcessChainLbl;
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN Model Procedure Line";
    SourceTableView = SORTING("Process Chain No.", "Item No.", "Line No.");

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    Editable = false;
                    StyleExpr = StyleActionDesc_G;
                }
                field("Task Code"; Rec."Task Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Task Code.';
                    Editable = false;
                    StyleExpr = StyleActionDesc_G;
                    Visible = false;
                }
                field("Affects Ending Date"; Rec."Affects Ending Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the affected ending date.';
                    Editable = false;
                }
                field("Calculation Condition"; Rec."Calculation Condition")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calculation Condition.';
                    Editable = false;
                }
                field("Description 2"; Rec."Description 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description 2.';
                    Editable = false;
                    Visible = false;
                }
                field(Dependency; Rec.Dependency)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Dependency.';
                    Editable = false;
                    Visible = false;
                }
                field("Start Date"; Rec."Start Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Start Date.';
                    StyleExpr = StyleStartDate_G;
                }
                field(Duration; Rec.Duration)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Duration.';
                    Editable = false;
                }
                field("Confirmed Date"; Rec."Confirmed Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Confirmed Date.';
                    StyleExpr = StyleConfirmedDate_G;
                }
                field("Due Date"; Rec."Due Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Due Date.';
                    Editable = false;
                    StyleExpr = StyleDueDate_G;
                }
                field(Responsibility; Rec.Responsibility)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Responsibility.';
                    Editable = false;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Status.';
                    Editable = true;
                }
                field("Sample Type"; Rec."Sample Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sample Type.';
                    Editable = false;
                    Visible = false;
                }
                field("Document Type"; Rec."Document Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Type.';
                    Editable = false;
                    Visible = false;
                }
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                    Editable = false;
                    Visible = false;
                }
                field("Kind of receiver"; Rec."Kind of receiver")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Kind of receiver.';
                    Editable = false;
                    Visible = false;
                }
                field(Receiver; Rec.Receiver)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Receiver.';
                    Editable = false;
                    Visible = false;
                }
                field("Receiver Name"; Rec."Receiver Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Receiver Name.';
                    Editable = false;
                    Visible = false;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Employee Card")
            {
                ApplicationArea = All;
                Caption = 'Employee Card';
                Tooltip = 'Employee Card';
                Image = Employee;
                RunObject = Page "Salesperson/Purchaser Card";
                RunPageLink = Code = FIELD(Responsibility);
            }
            action("Create Order")
            {
                ApplicationArea = All;
                Caption = 'Create Order';
                Tooltip = 'Create Order';
                Image = MakeOrder;
                RunObject = Page "BET FN Model Procedure Card";
                RunPageLink = "Item No." = FIELD("Item No."),
                              "Line No." = FIELD("Line No.");
                RunPageView = SORTING("Item No.", "Line No.");
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        // Festlegen der Formatierung
        StyleDueDate_G := SetStyleDueDate();
        StyleStartDate_G := SetStyleStartDate();
        StyleActionDesc_G := SetStyleActionDesc();
        StyleConfirmedDate_G := SetStyleConfDate();

        //CopyStatusColor; //  Bedav LW 25042013 Aufruf neue Funktion zum Laden der Status-Bilder
    end;

    var
        StyleActionDesc_G: Text[30];
        StyleStartDate_G: Text[30];
        StyleDueDate_G: Text[30];
        StyleConfirmedDate_G: Text;
        ProcessChainLbl: Label 'Process Chain';

    [Scope('OnPrem')]
    procedure SetStyleDueDate(): Text
    begin
        // Style von Fälligkeitsdatum
        if (Rec."Manual Due Date" or Rec."Affects Ending Date") then begin
            if (Rec."Due Date" > Rec."Start Date") then
                exit('Unfavorable')
            else
                exit('Favorable');
        end else
            exit('Standard');
    end;

    [Scope('OnPrem')]
    procedure SetStyleStartDate(): Text
    begin
        // Style von Startdatum
        /*IF ("Start Date" < WORKDATE) AND (Status = Status::Open) then begin
          IF "Manual Start Date" THEN
            StyleStartDate_G := 'Unfavorable'
          ELSE
            StyleStartDate_G := 'Attention';
        end else begin
          IF "Manual Start Date" THEN
            StyleStartDate_G := 'Strong'
          ELSE
            StyleStartDate_G := 'Standard';
        end; */

        exit('Standard');

    end;

    [Scope('OnPrem')]
    procedure SetStyleActionDesc(): Text
    begin
        // Style Beschreibung
        /*IF ("Manual Start Date" OR "Manual Due Date")  then begin
          IF SuccessorExists(Rec) THEN
            StyleActionDesc_G := 'Strong'
          ELSE
            StyleActionDesc_G := 'StrongAccent';
        end else begin
          IF SuccessorExists(Rec) THEN
            StyleActionDesc_G := 'Standard'
          ELSE
            StyleActionDesc_G := 'StandardAccent';
        end;  */

        if Rec."Manual Start Date" or Rec."Manual Due Date" then
            exit('Strong')
        else
            if Rec.SuccessorExists(Rec) then
                exit('Standard')
            else
                exit('Accent');
        exit('Standard');

    end;

    [Scope('OnPrem')]
    procedure SetStyleConfDate(): Text
    begin
        if (Rec."Start Date" < xRec."Due Date") then
            exit('Attention')
        else
            exit('Standard');
    end;
}

