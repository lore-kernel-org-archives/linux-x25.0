Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796008869;
	b=R0JWz2omxcHyenlUOg6cx2MNAny1revOVQGSd23pgPhqDzKnFRaZd3QknWrfQ4qapRyd
	 PkXdmHJVU/nf3RbDbNbbmXwamqyE4dwxMUKdPVTW2fvKKH//JAGcYxej2kZCLh/uprdN+
	 izwz3gF0jOdpnU154GsUh4aDBxOtjldqA9DT5neKB3z2Ciq5wZdonVRSoGEVe8iivNSbu
	 d6Ag8ZAlvVOl/yQKlr4/VRTez48I6d/A/NUgxOlb+JbhZ4qr+Gv+0elsjv2JbP56nW++B
	 hWliAhKvUGnQV/6kCnaB5QjK8WvwlwUGYs+HT3TmsWbkIlFyGyAzRruhkLySgOUvXzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796008869;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=WUwhDgDlHlOA8LB5RwGGBSyD0h/O1RZTqOuXJJ/yKVk=;
	b=vOnY+5YsDcHxMzi9Nwz5tnGKoGJaqliPbCu/YW1Ye1ls26U6SlRZlHr6Xqp1iyyIU5T+
	 Gk+tC6QThy9dF9wfQ6Zx7nNcH7DX9JI0aF3j78Ud8poEsJfpksynVWI/dvn/IGHg/vWyK
	 2ikNgb0Y/t0XK3R8VwdPrBFsHok50QdZBaaf1HkFS6KDoot7Tk+w0YygIvFVH/6Oz6tg8
	 2i4f6v3zkC8DsXQwPlYysnFEaz2ysOoOh1M3RpHrsICpGj4+QCjj67k7138YOzEZPG5Bc
	 0IqTjIO5bk6zL3IPlIZ4miOq0wNzuN9nP9ItkVzwXb0N3TFnvccN+j3MSNV/ZbaS6pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="inoec/CV";
	arc=none smtp.remote-ip=209.85.219.72
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E16B1606A31C
	for <linux-x25@vger.kernel.org>; Mon, 30 Nov 2026 03:21:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E16B1606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=inoec/CV
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9211d51dcefso180766396d6.3
        for <linux-x25@vger.kernel.org>; Sun, 29 Nov 2026 19:21:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796008868; x=1796613668; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WUwhDgDlHlOA8LB5RwGGBSyD0h/O1RZTqOuXJJ/yKVk=;
        b=inoec/CVzeXIdveThyQIIkO1Gdj8KOd9iJrE0mzWuvxBseP+QdjjtvD8LF2XI1UgTw
         cBpbaW+ImDn2Pt+bIFUAqtgNl1zan77bVBk01kC/WJ0XnI6+X9ysFMHKVvKmZT3Pxdrm
         WEJWYaSnyBBo56VYe23jC0AZyB14xqA6tiZkyhTSK7qK63NzmgSZEZQ/oedGxttmJ87n
         47shjXubJNWuobtk/CDRi2XbfK0cWpAziUytKTBCh4wWx+R0zFYoxPE0PIHUtQUiRpfJ
         Xv9TUBfsJdFOD6vCwMdLz8UjRKsBb/bV3Z4R1dGSp2DQbnOJ4HuExobHco76d6WuC4Cd
         56hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796008868; x=1796613668;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WUwhDgDlHlOA8LB5RwGGBSyD0h/O1RZTqOuXJJ/yKVk=;
        b=ylu/VJk6d4t63Zexgqg7YDwz4tkDwjdI6zw9+kN/RCPKqN8GevFeaN5J3Hg54EhEWi
         47ix+zERQZ4EvljsxGzF6F6gSrPda2+Z/iNMDfIJK7wiRLNnoZWmjCace6hBEz+S/Mqc
         CNKti553JyM31zm0GFjy7Zx9Y3XmnkaX5bMvyscmBeisZg4VDoH6TmQPq50/yrXV0JVU
         oPEyyf1SxDvCnVystk7vbmui1zbp6Ui4lQAQ9tDcLlVTe/Hu49D02ujQU/iELcY8CQPA
         pteiKEv1S9nxmVQ3HRRVIfFVm7Z7zWOJvhkrxBg+ythFnWkDUCPmE7pWEt8FxX8kCzMf
         Apkg==
X-Gm-Message-State: APuU4Z/byG7dILdELA5BphGjYMbCXADzsa26VS9O5F7s8nf6qASo07De
	oJFMJpjqt32puBOLfUjRtWocuWRTQYBP+58GpKHEU+PviSTsKVFGlbiHOQ3OrQ3dZkWE6wGS0nB
	SlEl2b/Jr4g==
X-Received: from qvaa7.prod.google.com ([2002:ad4:5c47:0:b0:921:b61:fe73])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:1c0c:b0:921:200f:c7e
 with SMTP id 6a1803df08f44-92134a52facmr626412556d6.12.1796008867528; Sun, 29
 Nov 2026 19:21:07 -0800 (PST)
Date: Sun, 29 Nov 2026 22:21:06 -0500
In-Reply-To: <tencent_AD34C10B65771ADD86725F3221EE31778507@qq.com>
X-Mailing-List: linux-x25@vger.kernel.org
List-Id: <linux-x25.vger.kernel.org>
List-Post: <mailto:linux-x25@vger.kernel.org>
List-Help: <mailto:linux-x25+help@vger.kernel.org>
List-Subscribe: <mailto:linux-x25+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-x25+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-x25+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <tencent_AD34C10B65771ADD86725F3221EE31778507@qq.com>
Message-ID: <willemb.1ecc71273e778@google.com>
Subject: Re: [PATCH net 0/2] net: lapbether: fix lock cycles reported by syzbot
From: willemb@google.com
To: Yu Gao <SuperSkidder@qq.com>, Martin Schiller <ms@dev.tdt.de>, netdev@vger.kernel.org
Cc: linux-x25@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Xie He <xie.he.0141@gmail.com>, 
	Hillf Danton <hdanton@sina.com>, syzbot+059a2795ad4cff2a2695@syzkaller.appspotmail.com, 
	syzbot+8328573e4d0514392471@syzkaller.appspotmail.com, 
	Yu Gao <SuperSkidder@qq.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed; delsp=yes
Content-Transfer-Encoding: base64

WXUgR2FvIHdyb3RlOg0KPiBMQVBCIHRyYW5zbWl0cyBmcmFtZXMgdGhyb3VnaCBsYXBiZXRoX2Rh
dGFfdHJhbnNtaXQoKSB3aXRoIGxhcGItPmxvY2sNCj4gaGVsZCwgYW5kIGxhcGJfdW5yZWdpc3Rl
cigpIHRha2VzIGxhcGItPmxvY2sgd2l0aCBsYXBiX2xpc3RfbG9jayBoZWxkDQo+IGZvciB3cml0
aW5nLiBXaGVuIHRoZSBFdGhlcm5ldCBkZXZpY2UgdW5kZXIgYSBsYXBiZXRoIGRldmljZSBpcyBh
DQo+IHR1bm5lbCAoZ3JldGFwIG9yIHZ4bGFuIGluIHRoZSBzeXpib3QgcmVwcm9kdWNlcnMpIHdo
b3NlIHBhY2tldHMgYXJlDQo+IHJvdXRlZCB0aHJvdWdoIGEgbGFwYmV0aCBkZXZpY2UsIGEgZnJh
bWUgc2VudCBieSBMQVBCIGNvbWVzIGJhY2sgaW50bw0KPiBsYXBiZXRoX3htaXQoKSwgd2hpY2gg
cnVucyB1bmRlciB0aGUgVFggbG9jayBvZiB0aGF0IGRldmljZSBhbmQgdGFrZXMNCj4gdXBfbG9j
ayBiZWZvcmUgY2FsbGluZyBpbnRvIExBUEIuIExBUEIgdGhlbiB0YWtlcyBsYXBiX2xpc3RfbG9j
ayB0bw0KPiBsb29rIHVwIHRoZSBkZXZpY2UsIHdoaWNoIGNsb3NlcyBhIGN5Y2xlLiBsYXBiZXRo
X3JjdigpIGFsc28gY2FsbHMgaW50bw0KPiBMQVBCIHdpdGggdXBfbG9jayBoZWxkLg0KDQo+IFBh
dGNoIDEgc3RvcHMgaG9sZGluZyB1cF9sb2NrIGFjcm9zcyBjYWxscyBpbnRvIExBUEIgYW5kIHJl
bW92ZXMgaXQuDQo+IENsb3NpbmcgdGhlIGRldmljZSBub3cgY2xlYXJzICJ1cCIgYW5kIHdhaXRz
IGZvciBsYXBiZXRoX3htaXQoKSBhbmQNCj4gbGFwYmV0aF9yY3YoKSB3aXRoIHN5bmNocm9uaXpl
X25ldCgpIGJlZm9yZSBsYXBiX3VucmVnaXN0ZXIoKS4gVGhpcw0KPiBmaXhlcyB0aGUgbGFwYl9k
YXRhX3JlY2VpdmVkIHJlcG9ydC4NCg0KPiBQYXRjaCAyIG1ha2VzIGxhcGJldGggYW4gTExUWCBk
ZXZpY2UsIHNvIHRoYXQgdGhlIGNvcmUgbm8gbG9uZ2VyIHRha2VzDQo+IHRoZSBUWCBsb2NrIGFy
b3VuZCBsYXBiZXRoX3htaXQoKS4gV2l0aCBwYXRjaCAxIGFsb25lLCB0aGUNCj4gbGFwYl9jb25u
ZWN0X3JlcXVlc3QgcmVwcm9kdWNlciBzdGlsbCByZXBvcnRzIGEgY3ljbGUgdGhyb3VnaA0KPiBf
eG1pdF9YMjUuIFBhdGNoIDIgcmVtb3ZlcyBpdC4NCg0KPiBUZXN0aW5nIHdhcyBkb25lIG9uIFFF
TVUgd2l0aCB0aGUgc3l6Ym90IGNvbmZpZywgd2l0aCBsb2NrZGVwIGFuZA0KPiBLQVNBTiBlbmFi
bGVkOg0KDQo+IC0gT24gYW4gdW5wYXRjaGVkIGtlcm5lbCwgYm90aCBDIHJlcHJvZHVjZXJzIHJl
cG9ydCBhIGN5Y2xlIHdpdGhpbiAxNQ0KPiAgICBzZWNvbmRzLiBXaXRoIGJvdGggcGF0Y2hlcywg
bmVpdGhlciByZXBvcnRzIGFueXRoaW5nIGluIHJ1bnMgb2YgNDAwDQo+ICAgIGFuZCA2MDAgc2Vj
b25kcyBlYWNoLg0KPiAtIEEgZnVuY3Rpb25hbCB0ZXN0IHJ1bnMgb25lIGxhcGJldGggZGV2aWNl
IG92ZXIgYSB2ZXRoIHBhaXIsIHdpdGggdGhlDQo+ICAgIG90aGVyIGVuZCBkcml2ZW4gYXMgYSBM
QVBCIERDRSBmcm9tIHVzZXIgc3BhY2UuIEl0IGNvdmVycyBsaW5rIHNldHVwDQo+ICAgIGFuZCB0
ZWFyZG93biBmcm9tIGVpdGhlciBzaWRlLCBhYm91dCAxMDAgZnJhbWVzIGZyb20gdGhlIHBlZXIg
YW5kIDM3MA0KPiAgICBmcmFtZXMgdG8gdGhlIHBlZXIgdGhyb3VnaCBsYXBiZXRoX3htaXQoKSwg
YW5kIGNsb3NpbmcgdGhlIGRldmljZQ0KPiAgICBtaWQtdHJhbnNmZXIuIEFsbCBmcmFtZXMgYXJy
aXZlIGluIG9yZGVyLCBhbmQgdGhlIG91dHB1dCBpcyBpZGVudGljYWwNCj4gICAgd2l0aCBhbmQg
d2l0aG91dCB0aGUgc2VyaWVzLg0KPiAtIDMwMCB1cC9kb3duIGN5Y2xlcyBvZiBhIGxhcGJldGgg
ZGV2aWNlIHdoaWxlIGZyYW1lcyBhcmUgc2VudCBpbiBib3RoDQo+ICAgIGRpcmVjdGlvbnMgcHJv
ZHVjZSBubyB3YXJuaW5ncy4NCj4gLSBBIGxhcGJldGggZGV2aWNlIG9uIGEgZ3JldGFwIHR1bm5l
bCB3aG9zZSByZW1vdGUgYWRkcmVzcyBpcyByb3V0ZWQNCj4gICAgYmFjayB0aHJvdWdoIHRoZSBz
YW1lIGxhcGJldGggZGV2aWNlOiBvbiBhbiB1bnBhdGNoZWQga2VybmVsLCBhIFNBQk0NCj4gICAg
cmVjZWl2ZWQgdGhyb3VnaCB0aGUgdHVubmVsIGRlYWRsb2NrcyBvbiB1cF9sb2NrIHdoZW4gdGhl
IFVBIGNvbWVzDQo+ICAgIGJhY2sgaW50byBsYXBiZXRoX3htaXQoKS4gV2l0aCB0aGUgc2VyaWVz
LCB0aGUgbG9vcGVkIElQIHBhY2tldCBpcw0KPiAgICBkcm9wcGVkLCBpbiB0aHJlZSBvdXQgb2Yg
dGhyZWUgcnVucy4gV2l0aCBhbiBNUExTIHJvdXRlIGluc3RlYWQNCj4gICAgKGZpcnN0IGJ5dGUg
MHgwMCksIHRoZSBUMSB0aW1lciBwYXRoIGRlYWRsb2NrcyBvbiBsYXBiLT5sb2NrIHdpdGggYW5k
DQo+ICAgIHdpdGhvdXQgdGhlIHNlcmllcy4NCg0KICAgICBUaGlzIHBvaW50cyB0byB0aGUgYWN0
dWFsIHJvb3QgY2F1c2UgaW4gbmV0L2xhcGIvOiBsYXBiX2RhdGFfdHJhbnNtaXQoKSAgDQppbnZv
a2VzDQogICAgIGxhcGJldGhfZGF0YV90cmFuc21pdCgpIC0+IGRldl9xdWV1ZV94bWl0KCkgc3lu
Y2hyb25vdXNseSB3aGlsZSBob2xkaW5nDQogICAgICZsYXBiLT5sb2NrLCBhbmQgbGFwYl91bnJl
Z2lzdGVyKCkgdGFrZXMgJmxhcGItPmxvY2sgKGFuZCBldmVuIGNhbGxzDQogICAgIHVzbGVlcF9y
YW5nZSgpKSB3aGlsZSBob2xkaW5nIHdyaXRlX2xvY2tfYmgoJmxhcGJfbGlzdF9sb2NrKS4NCg0K
ICAgICBXb3JraW5nIGFyb3VuZCB0aGUgY3ljbGUgcHVyZWx5IGluIGxhcGJldGhlciBvbmx5IGhp
ZGVzIHRoZSBzeXpib3QgIA0KSVB2NC9JUHY2DQogICAgIHJlcHJvZHVjZXJzIGJlY2F1c2UgSVB2
NC9JUHY2IGhlYWRlcnMgc3RhcnQgd2l0aCAweDQ1LzB4NjAgYW5kIGdldCAgDQpkcm9wcGVkIGlu
DQogICAgIGxhcGJldGhfeG1pdCgpIGJlZm9yZSBjYWxsaW5nIGludG8gTEFQQi4gQW55IHR1bm5l
bCBwYXRoIHdob3NlIG91dGVyICANCnBhY2tldA0KICAgICBzdGFydHMgd2l0aCAweDAwLzB4MDEv
MHgwMiAoc3VjaCBhcyB0aGUgTVBMUyByb3V0ZSB0ZXN0ZWQgaGVyZSwgb3IgYSBUQw0KICAgICBy
ZXdyaXRlKSBzdGlsbCByZS1lbnRlcnMgTEFQQiBmcm9tIHVuZGVyICZsYXBiLT5sb2NrOg0KICAg
ICAtIE9uIHRoZSBzYW1lIGxhcGJldGggZGV2aWNlLCBpdCBpbW1lZGlhdGVseSBzZWxmLWRlYWRs
b2NrcyBvbiAgDQombGFwYi0+bG9jaw0KICAgICAgIChhbmQgUGF0Y2ggMiB0dXJucyB0aGUgVFgg
cGF0aCBpbnRvIHRoZSBzYW1lIGhhcmQgZGVhZGxvY2sgdG9vKS4NCiAgICAgLSBBY3Jvc3MgdHdv
IGxhcGJldGggZGV2aWNlcyAobGFwYjAgLT4gdHVubmVsIC0+IGxhcGIxKSwgIA0KbGFwYmV0aF94
bWl0KGxhcGIxKQ0KICAgICAgIHRha2VzIHJlYWRfbG9ja19iaCgmbGFwYl9saXN0X2xvY2spIGFu
ZCBzcGluX2xvY2tfYmgoJmxhcGIxLT5sb2NrKSAgDQp3aGlsZQ0KICAgICAgIGhvbGRpbmcgJmxh
cGIwLT5sb2NrLCByZWNyZWF0aW5nIGJvdGggdGhlIGxhcGJfbGlzdF9sb2NrIDwtPiAgDQombGFw
Yi0+bG9jaw0KICAgICAgIGRlYWRsb2NrICh2cyBsYXBiX3VucmVnaXN0ZXIoKSkgYW5kICZsYXBi
LT5sb2NrIHJlY3Vyc2l2ZS9BQi1CQSAgDQpsb2NraW5nLg0KDQogICAgIERlY291cGxpbmcgdGhp
cyBhdCB0aGUgTEFQQiBsYXllciBpbnN0ZWFkIOKAlCByZWxlYXNpbmcgbGFwYl9saXN0X2xvY2sg
IA0KcmlnaHQNCiAgICAgYWZ0ZXIgdW5saW5raW5nIGluIGxhcGJfdW5yZWdpc3RlcigpIGFuZCBu
b3QgY2FsbGluZyAgDQpjYWxsYmFja3MtPmRhdGFfdHJhbnNtaXQoKQ0KICAgICB1bmRlciAmbGFw
Yi0+bG9jayAoZS5nLiBkZWZlcnJpbmcgdHJhbnNtaXQgb3V0c2lkZSAmbGFwYi0+bG9jaykg4oCU
IGZpeGVzICANCnRoZQ0KICAgICByb290IGxvY2sgaW52ZXJzaW9uIGFjcm9zcyBUWCwgUlgsIGFu
ZCB0aW1lcnMgd2l0aG91dCByZWdyZXNzaW5nIFRYIGxvb3ANCiAgICAgZGV0ZWN0aW9uLg0KDQo+
IE5vIGVuZC10by1lbmQgdGVzdCB3aXRoIFguMjUgc29ja2V0cyB3YXMgZG9uZS4NCg0KPiBZdSBH
YW8gKDIpOg0KPiAgICBuZXQ6IGxhcGJldGhlcjogZG9uJ3QgaG9sZCB1cF9sb2NrIHdoaWxlIGNh
bGxpbmcgaW50byBMQVBCDQo+ICAgIG5ldDogbGFwYmV0aGVyOiB1c2UgbG9ja2xlc3MgVFgNCg0K
PiAgIGRyaXZlcnMvbmV0L3dhbi9sYXBiZXRoZXIuYyB8IDQyICsrKysrKysrKysrKysrKystLS0t
LS0tLS0tLS0tLS0tLS0tLS0NCj4gICAxIGZpbGUgY2hhbmdlZCwgMTggaW5zZXJ0aW9ucygrKSwg
MjQgZGVsZXRpb25zKC0pDQoNCj4gLS0NCj4gMi41NC4wIChBcHBsZSBHaXQtMTU3KQ0KDQoNCg0K
