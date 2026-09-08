/// <summary>
/// Codeunit contains event subscribers for codeunit 99000830 "Create Reserv. Entry".
/// Modules: [component-providing]
/// </summary>
codeunit 5407861 "BET FN Create Reserv. Entry EH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Create Reserv. Entry", OnAfterSignFactor, '', false, false)]
    local procedure CreateReservEntry_OnAfterSignFactor(ReservationEntry: Record "Reservation Entry"; var Sign: Integer)
    begin
        if not (ReservationEntry."Source Type" in [Database::"BET FN Component Providing Ln", Database::"BET FN Purchase Component Line"]) then
            exit;

        Sign := -1;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Create Reserv. Entry", OnAfterCheckSourceTypeSubtype, '', false, false)]
    local procedure CreateReservEntry_OnAfterCheckSourceTypeSubtype(var ReservationEntry: Record "Reservation Entry"; var IsError: Boolean)
    begin
        if not (ReservationEntry."Source Type" in [Database::"BET FN Component Providing Ln", Database::"BET FN Purchase Component Line"]) then
            exit;

        IsError := false;
    end;
}