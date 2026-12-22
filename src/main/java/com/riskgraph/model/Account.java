package com.riskgraph.model;

/** 账户实体（图中的一个节点） */
public class Account {
    private long accountId;
    private String name;
    private String idCard;
    private String phone;
    private String city;
    private int riskLevel;

    public Account() {}

    public Account(long accountId, String name, String city, int riskLevel) {
        this.accountId = accountId;
        this.name = name;
        this.city = city;
        this.riskLevel = riskLevel;
    }

    public long getAccountId() { return accountId; }
    public void setAccountId(long accountId) { this.accountId = accountId; }
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    public String getIdCard() { return idCard; }
    public void setIdCard(String idCard) { this.idCard = idCard; }
    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }
    public String getCity() { return city; }
    public void setCity(String city) { this.city = city; }
    public int getRiskLevel() { return riskLevel; }
    public void setRiskLevel(int riskLevel) { this.riskLevel = riskLevel; }

    @Override
    public String toString() {
        return "Account{id=" + accountId + ", name='" + name + "', city='" + city
                + "', risk=" + riskLevel + "}";
    }
}
