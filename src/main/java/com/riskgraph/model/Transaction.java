package com.riskgraph.model;

import java.math.BigDecimal;
import java.util.Date;

/** 交易记录（图中的一条边：账户 -> 账户） */
public class Transaction {
    private long txId;
    private long srcAccount;
    private long dstAccount;
    private BigDecimal amount;
    private Date txTime;
    private String channel;
    private int fraud;

    public Transaction() {}

    public long getTxId() { return txId; }
    public void setTxId(long txId) { this.txId = txId; }
    public long getSrcAccount() { return srcAccount; }
    public void setSrcAccount(long srcAccount) { this.srcAccount = srcAccount; }
    public long getDstAccount() { return dstAccount; }
    public void setDstAccount(long dstAccount) { this.dstAccount = dstAccount; }
    public BigDecimal getAmount() { return amount; }
    public void setAmount(BigDecimal amount) { this.amount = amount; }
    public Date getTxTime() { return txTime; }
    public void setTxTime(Date txTime) { this.txTime = txTime; }
    public String getChannel() { return channel; }
    public void setChannel(String channel) { this.channel = channel; }
    public int getFraud() { return fraud; }
    public void setFraud(int fraud) { this.fraud = fraud; }

    @Override
    public String toString() {
        return "Transaction{id=" + txId + ", " + srcAccount + "->" + dstAccount
                + ", amount=" + amount + ", fraud=" + fraud + "}";
    }
}
