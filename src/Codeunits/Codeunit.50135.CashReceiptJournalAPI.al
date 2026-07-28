codeunit 50135 "CashReceiptJournalAPI"
{
    procedure PostCashReceiptJournalLine(GenJournalLineSystemId: Guid): Text
    var
        GenJournalLine: Record "Gen. Journal Line";
        GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line";
    begin
        if not GenJournalLine.GetBySystemId(GenJournalLineSystemId) then
            Error('Cash receipt journal line with SystemId %1 not found.', GenJournalLineSystemId);

        GenJnlPostLine.RunWithCheck(GenJournalLine);

        if GenJournalLine.GetBySystemId(GenJournalLineSystemId) then
            GenJournalLine.Delete(true);

        exit('Cash receipt journal line posted successfully.');
    end;
}
