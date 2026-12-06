Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796549017;
	b=oWScClSuz5V+Q4trffUlV03v/GJw/M9VRYrKpakrVjSaTimKOptJr6wWbf6s/iSxQ0h3
	 BAurbI/o+qT23EVVFxAMknKVlRa/3hYlfOvJixaTJ0/6Rf0Mx/mgJrPS6ndylNCBFVy0r
	 e/WmXkOZXnoU7WGwErOAP06yC6so59HMg24t9mRjnLzi9qO24nLljxurs7g8xQdc5E07+
	 4UFHHgWVTKdhBVjZIXVZXspOlib6LvSMA0ARu+cHr/aARBgUliQH+AHQv773lp6rVq7z2
	 HCXQWS4zbtf4HPvLOn2rQwNgMhqLeasAbp500cK1UjJGo5D5uKk6nUiru9NHfRIJObg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796549017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=a0Dc7w0EnXNDn8FgTUBfpaWz6o77Zfy41do68e2JF9Y=;
	b=UNsZTn8P1eEJ1Q/wNGCP1CekBaCHj07iJlig4UfdiAhJ0b717TBjZI7OdkBKVhrz0KJV
	 cwD8DSzWf5UjEO6mxvwRarsQOm7mgutbH6i3bllp/0yAjKbG8oxP+MhlMLKEQqEkVxn1Y
	 A0272UK8LXC0eGKrwxjt8MKbUzK4yQ47wY8yY5CCCbntJo7NtfmmDdRIJAdt3q/PD4xs8
	 8sda2naU5zyJi7DEAJ5RFsZiGTKGN1BX/q5rOXpxhz4uj04NZlfUvuNAtdN3FgZwzP5ij
	 bpGuTcF16rE3M+tXMjML0cevjSOg9sLNx6dTn1J6zfVR+iqdTOvB4gp5/TLrrwJhFQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=QwnvPkU2;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 418BF606A336
	for <linux-sctp@vger.kernel.org>; Sun,  6 Dec 2026 09:23:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 418BF606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=QwnvPkU2
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso5472380a12.0
        for <linux-sctp@vger.kernel.org>; Sun, 06 Dec 2026 01:23:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796549015; x=1797153815; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a0Dc7w0EnXNDn8FgTUBfpaWz6o77Zfy41do68e2JF9Y=;
        b=QwnvPkU2ZXCa+3BcARmx3psXy2tAlnecGCCFxeUsaG6hHD/UtE7CEgehfG9TAWxj9X
         MqnLi9bfOoG4e1GUZCamr03n6tHLI8pmlklGLynJoYsVySpA3zk9N2eWQU33zsbqtTxP
         9fQeTd2aZqedmLlxcIocnsSIvkjdA1cuzCl+uinSiFJogI+zmCJNYwk6wbowa75GL7a7
         nIIbUJ7vpEMAn589jLfrk25F1k89PO2wNJAKkxp9qMFY+k4o6Sg4DxGs98SqsJJLiJcw
         CQvSO3rIAlFbUhxN7an1kU6c+4cVqZt8td7+CTwvsjSHN/EhHQ3BKNw70LvDn6yCWnXB
         43uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796549015; x=1797153815;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a0Dc7w0EnXNDn8FgTUBfpaWz6o77Zfy41do68e2JF9Y=;
        b=z8OV91K13ppQEv8H00RcxN3Vf7ay4o6ecQUaPAH4RbCu26nwwhqiNG0zCWp3flxu+e
         BltFTka/G3qONWse26TH8uDUc2VBQkH3cd37lmv9S+3z5I3S5baY2Cv4qd4PSHDOD+f7
         aUngJ4K0BZKLVsJ+ntCODSRmNV1Q1wQB12ogs5mZrGMWwLw839K3yfWC/D6ma6ijCd//
         QoBNE4WA8lCiprkQEwx6YWPD7XqEX+Zov3O/b/L+I1FrOYzHsVwubkc4Xabv8mv04kKC
         tyMEfv2RzGY3AyoYRLRPIeLikRK62teXQfaAxFhKh2i+r9B/cxv2nDc2bWIPFenGD+/a
         EpAg==
X-Forwarded-Encrypted: i=1; AL+hErHQPzzpCEqmB7qXxMdOd/pIhoXGLHqP9mgA/fi/GDOHEqaLb5yBVmk4pkMYYEs8T3mBfEV8dvxCpd2S@vger.kernel.org
X-Gm-Message-State: APuU4Z9hbRrpNGBhgeV1sachjF/yLIEqYRz0rHT1Fvy0uxOlJ0w8n0Vr
	YCSXRbbTWlh0rk4C/oVBCQYcU1oiQYRjeuG755G+BgcdVmrutKsFYp67MgXOre199g==
X-Gm-Gg: AZFdTZfe1fspzk4UPfiB0FnI9+s9Hg7Efq7/KP4/LhrNgINRmEzHZOV/nAhBX/Lb21D
	kT+oT2xfbpRI4phFbsvv3bIIcCWKj1hoqPoCBulGGaWc+1PKIg3bU69HApVR2HYdv/EQtF2VkCk
	6Hzoj4K6ylNMree+1L4oYmC013scN3yLJCVdXaPLhNjixyyLgpZ0POMxyKZ4cbOjjH534HOqB+3
	OHDZ+atmHlyuPRX1xtbcAaZSZrE/2RHnJvWhebXN461BypElHZh3Mzq+M62SQcFxFPuaWW9oTsc
	Tde2Yg8fphtFHoxApQkfg0sdKWHKMbDJBwDmr9O/WaGc3OvKXE1D7OlUKtpDlg/Rti8Pe3AIfHs
	WDhl86Z/poaVuJyn9QezlZDmr7YnHebCkU2NgRJ1svFvN3uDiKKtYripDozgAPVMJ96i/ujSJ+t
	UD2C77t2zcXpFVV3QlbFQ4aifLckjeqTU6C6Ehz6m5TP0qzo71MZr+iX1PblWG1XcD+ITSBzYmS
	Up6k80bIqNtts5/Ep3D68YzDrh0QZMU6jri/GfG8oDYvhVg2WYxngXg/cvFHThm3WHqoPFnBCDz
	ncn45vh64+ccJdRDneZ7qvoh0hOnMJejfsIX29d2sjTOy3o1Ov1fs/SEZEiv9/0M/QZFqqtJ2Cl
	KS1Ol+ahdGyso7PIK2hm+ZIOeAJPUH7A1V9MZBM349KlAKPRfKDQ92mxmp43CilaB3PkfRCkfvh
	1dU8b7WPQZ1gLfjBQlaVnhn3aKsLU/uGWfKg8/p+EaokU/9uSMe1BB8GThNbDoty/8tn7mtv789
	ZRe/vD954dE0KJPYiGCkOl85KNQn3/7fm6tcj2oYAzrXp5kqbturAilY6xqpEVP9SvapELAUXKe
	1hKj6nujkSA0/9mVw719E8Rwm00Bt61BWfrKdqpfn7gP
X-Received: by 2002:a17:906:b7c7:b0:c54:e227:3f69 with SMTP id a640c23a62f3a-c54e22740edmr125088866b.23.1796549013747;
        Sun, 06 Dec 2026 01:23:33 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54affbb4.dip0.t-ipconnect.de. [84.175.251.180])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbc0070absm2346583a12.30.2026.12.06.01.23.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:23:33 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	sdf.kernel@gmail.com,
	willemb@google.com,
	willemdebruijn.kernel@gmail.com,
	ncardwell@google.com,
	kuniyu@google.com,
	alice.kernel@fastmail.im,
	wang.zhan@smartx.com,
	marcelo.leitner@gmail.com,
	lucien.xin@gmail.com,
	linux-sctp@vger.kernel.org,
	dsahern@kernel.org,
	dahern@nvidia.com,
	steffen.klassert@secunet.com,
	nbd@nbd.name
Subject: [PATCH net v2 3/3] net: gso: count the SCTP header of encapsulated SCTP GSO packets
Date: Sun,  6 Dec 2026 10:23:27 +0100
Message-ID: <ff8be6c888c6a45940d53ea4cd241583abeefe60.1796548830.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796548830.git.julius@bairaktaris.de>
References: <cover.1796548830.git.julius@bairaktaris.de>
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

skb_gso_transport_seglen() adds the SCTP common header for an SCTP GSO
packet only in its unencapsulated branch. SCTP over UDP (RFC 6951)
sends its GSO packets encapsulated: sctp_v4_xmit() and sctp_v6_xmit()
add SKB_GSO_UDP_TUNNEL_CSUM and set skb->encapsulation and the inner
transport header at the SCTP header. The encapsulated branch then
counts only the outer UDP header, and skb_gso_size_check() adds the
length of each frag_list member, which holds the chunks of one segment:
every segment is counted 12 bytes short. The MTU checks of ip_forward(),
ip6_forward(), ip_finish_output_gso() and ip6_finish_output_gso() then
let segments that exceed the MTU by up to 12 bytes leave whole.

Add the SCTP header in the encapsulated branch as well.

An SCTP association over UDP with a 1500-byte path MTU, forwarded by a
router whose egress has a 1496-byte MTU (QEMU, network namespaces): on
net the router hands the egress 20 (IPv4) and 28 (IPv6) GSO packets
with segments of up to 1500 bytes, in each of 2 runs; with this change
none, and it counts the packets it refuses in FragFails and
Ip6InTooBigErrors (5 runs, one with KASAN).

The missing case was pointed out by the Sashiko review of the inner
UDP header fix.

Fixes: 600af7fd809a ("sctp: support for sending packet over udp4 sock")
Fixes: 259db53ba593 ("sctp: support for sending packet over udp6 sock")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
Changes in v2:
- No change; resend, rebased on net.
- v1: https://lore.kernel.org/netdev/95ea9cf917be201aae1fd8c59d7a2582a7bbece1.1795884313.git.julius@bairaktaris.de/

v1: new (Sashiko on ipmr v6 3/5).

 net/core/gso.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/core/gso.c b/net/core/gso.c
index eb95c9d2819b1..d62ced6f74f2a 100644
--- a/net/core/gso.c
+++ b/net/core/gso.c
@@ -158,6 +158,8 @@ static unsigned int skb_gso_transport_seglen(const struct sk_buff *skb)
 			thlen += inner_tcp_hdrlen(skb);
 		else if (shinfo->gso_type & SKB_GSO_UDP_L4)
 			thlen += sizeof(struct udphdr);
+		else if (unlikely(skb_is_gso_sctp(skb)))
+			thlen += sizeof(struct sctphdr);
 	} else if (likely(shinfo->gso_type & (SKB_GSO_TCPV4 | SKB_GSO_TCPV6))) {
 		thlen = tcp_hdrlen(skb);
 	} else if (unlikely(skb_is_gso_sctp(skb))) {
-- 
2.53.0

