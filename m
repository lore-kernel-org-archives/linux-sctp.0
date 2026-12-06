Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796549017;
	b=AG67Ovqyi3lazSPPeGMtt36Xf9iZt636qGW5WWZkEQK56eAtGzGcus9sbqOl49GADDu7
	 R2ZtJ+z4xux7iXoF7pYQ3KoGZjc3zG5EazE3hHPRipXc6OfcKbJieRfmVDfnDyVMHx0fo
	 s5AhazlvaOZ8V94EZ90jCgG8dOw1G3YRMfhfkyagMmMhtbbEjQ9wcyk1k4gfnwJ2QdaBX
	 6+aADvuw0P95SMm2hSPS8e91h1WRhmYnkaJ56o5th2eUi44xFHR2NAbS3cMO5ggARX2bl
	 AHy4g73IbW4+NMiRrJzbE2q7oIgf2iVKghmP1UY9QRXxJthUacgZsSiXZd7Lt7l1+UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796549017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mVyZXgCW4Ol+StcceiQnQUROXcjl3bNDSFFLliEgnFs=;
	b=xmoXitV4tu5LJ7ghxUWYxDC87euNgs0+jTJTiE6pN8tHzEjfProyNVGlYV0jGdVZ9LjG
	 QZhrH4aKD3kg8L5RsIL53+16RUWkl4yvs+Gt9Gmh3Z1eenerLWQThBgA6phNB1DksaV3w
	 Wk2xn+ZZkZfUoa/bn4rxRG3ih+h5eMg3v1a54LrYcd7wjuh1nRd7rK752A3Hd/KtGTB+0
	 tUkZhVVuE2Pwzpry45fWbXmlFK7Tqb8GCcEZ+LqDmwfMxnNH4lowjJW03kUawua63GX5F
	 mfD5l+zW6X8aTfVeU/85XJccR7dSZtKv1EmR5oia4NWPmcoySBM8SFr63q34BbLtVLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=o1uBgyjA;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E795606A338
	for <linux-sctp@vger.kernel.org>; Sun,  6 Dec 2026 09:23:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E795606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=o1uBgyjA
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b88d143160so2629507a12.1
        for <linux-sctp@vger.kernel.org>; Sun, 06 Dec 2026 01:23:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796549013; x=1797153813; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mVyZXgCW4Ol+StcceiQnQUROXcjl3bNDSFFLliEgnFs=;
        b=o1uBgyjAYxYJzUyJeH7CtS/6gEVKSWwxCoe8j3j0C+HPxUlDJr/RrgFGe2L1NjybPE
         mXcoole5/uKijfSJsD9SThi+22ZOrbWtE0nzPuX98BN9TTihbhIlX31Kzn+A99X/nLIo
         olFo9MT7kkbKKmrKg6JExXamo4a3SHCvgSnpUqF74ooEmSG30Q4fGVpcWGCkAEWztEI8
         5ubsI1m+lkaGsgkzh3J2ndWP/KinSMTuDlWrOkyt/VXTykJL+gngJfA+DzEctZ+ag4kk
         VHPrCyxo0/kIm/VyjF9x2QWZK7M66sGPlsMfyp39D6U52UmyqcMAj3kmF3QkRl1BZZCe
         C8qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796549013; x=1797153813;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mVyZXgCW4Ol+StcceiQnQUROXcjl3bNDSFFLliEgnFs=;
        b=Qby/H0uDJ9EePe3clG5SbYc5L8tJDpkqGGqMf78oPjJ0+jBDG2Wahw1k81XIKRW02R
         94s2NOFrcs43D6DCSgMVWKpqS+UfxF/j+dwLefo0X4BkW13UWLDRvUpx2nMm9Cm6s5Es
         n+Zp/kPad6pAJXUTgFPFFteA1aVXk350gdG+0UdHzDFxCnQpVSyJp7tnF3bRA8kiIO6K
         2qMpuTSCuAtD4N3q9hsEv3xYf4S/Zkq+4P+Vo1/efON/NwQNB/i4T6Gr4JCYfbg4eTj4
         1QO3VbXdsCz6KwwwD+77idChofBhnatvJssY9XAgJREg6o7EWLgFOZSGYQiz29fw0UUo
         M5dQ==
X-Forwarded-Encrypted: i=1; AL+hErEpHizaz0uQiGD3TKsJ2clQTIxT1S2SpNvAApOkgXwczOs1aZ+L4d4R+BI2F5lZspSV9O2goG22Gxej@vger.kernel.org
X-Gm-Message-State: AB4q+uFGcFMCDh093IhzlXIqtCjt86elTK5u+t9rPx1fDoAkMePT7U2l
	YxCa5eGWS3u0okAmV+ANdO92kxwomf50DROdM4sD5Vs0FCnJl5ZskkdnRwMjT2pTmQ==
X-Gm-Gg: AZFdTZd6k7CEvNQyFbRBdq9MK+ZB2mlTRHO77E5WMqMAhi7EpIx5l0ny2LWFYDWm2z8
	2a1MLEUUSOMJADJUEh7zazuj3xQY6ghOejfsbVBxcm7T9GEXi45viOaMXeRxGPR07TxI1JeWFSq
	dME00/kbtz35WH+N/m2wXOf3YNVdrXd7bgFQoMzZIflNYh36hr1gq3lRngL0gvaEqaP6kTDs440
	hCcKaIoZeQ/v84VLBewcVRG+dMlJxOcblUTfERIzGHbG9FrY1B3Oy4V9rtrA/PddachYd2LKxtU
	dhWkcjd5VjSFh1OEU50kDYM6S5jX5N2OZyG7xlByPiwou1NyZH1q7nnNIzAEQDkekyU3eAaBcku
	sHOrkDgpV2tJA0/IdyXEvNrjfZFizSfozPqRMuirjxBhaBy6wXK/4wJSZ6FM3YkUhf/KZDID4C4
	zhS/OOjWPK4vETHckImJTn/2nKosQ7coOcA8VISg5UwI7U+PF4FZ9jLVM6MrzqV4pSquQ2HyrBe
	4JzMMNzgXSc/ljx2skn8rg5Dqv1bhXu3/zZztibbEsvR2wqGCOFtcsc1eExq2jHrJWKNpX3cN8b
	HZjfVRWR8NJsA6F3xFMq2Sfyvo4QlEh9o5iAdeKbdZBq4x4faAOpyTXiGkMRXsyJ1hDTjSGvt+9
	IoL/DIcUuZjE+I0QvRPmex/RFIaZryo7S+6D7zwg5B3SK940wIoWtORam7gqOkoLGxMFTzzjKq+
	AjOieJ+YXUJUjpxU6XdujFvaVr60L5Xujud7jIDSsZqjwtN7ySTZenIDJOCiU4s+Qb2Gt7qTpmT
	GBfrTD8RYYLyt/kms5evafYEcmAXozT324zzn3C7TMTzHuBEx3pgCCIxUnkQd6tqc8EhSNgT6W2
	Vw8rJ1PJciyxWQk07AZa+I3Y3BS72t8I+F8b3sXb08jB
X-Received: by 2002:a05:6402:c9e3:b0:6bc:6b2e:9375 with SMTP id 4fb4d7f45d1cf-6bcc04f3c17mr3943658a12.6.1796549012925;
        Sun, 06 Dec 2026 01:23:32 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54affbb4.dip0.t-ipconnect.de. [84.175.251.180])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbc0070absm2346583a12.30.2026.12.06.01.23.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:23:32 -0800 (PST)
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
Subject: [PATCH net v2 2/3] net: gso: count the inner UDP header of encapsulated UDP GSO packets
Date: Sun,  6 Dec 2026 10:23:26 +0100
Message-ID: <d35328b48278de27eafce89a6bbb0172aceac8bd.1796548830.git.julius@bairaktaris.de>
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

skb_gso_transport_seglen() adds the inner TCP header length for an
encapsulated GSO packet, but not the inner UDP header for
SKB_GSO_UDP_L4, whose gso_size covers the payload only. Every segment
of a UDP GSO packet in a UDP tunnel, built by UDP GRO behind a tunnel
socket or sent with UDP_SEGMENT over VXLAN, is counted 8 bytes short.
The MTU checks of ip_forward(), ip6_forward(), ip_finish_output_gso() and
ip6_finish_output_gso() then let segments that exceed the MTU by up to
8 bytes leave whole.

Add the inner UDP header as the unencapsulated branch does.

Fixes: ee80d1ebe5ba ("udp: add udp gso")
Reviewed-by: Simon Horman <horms@kernel.org>
Reviewed-by: Eric Dumazet <edumazet@kernel.org>
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
Changes in v2:
- No change; resend, rebased on net.
- v1: https://lore.kernel.org/netdev/15b45da01382f8b3f96765ed07033aca4083a857.1795884313.git.julius@bairaktaris.de/

Changes in v1, since ipmr v6 3/5:
- Name the IPv6 users of the segment length in the commit message.
- v6: https://lore.kernel.org/netdev/25682585bdc914eaba2f9c5ee7473722bb2ddc10.1795295554.git.julius@bairaktaris.de/

 net/core/gso.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/core/gso.c b/net/core/gso.c
index b5bd269e56e4e..eb95c9d2819b1 100644
--- a/net/core/gso.c
+++ b/net/core/gso.c
@@ -156,6 +156,8 @@ static unsigned int skb_gso_transport_seglen(const struct sk_buff *skb)
 
 		if (likely(shinfo->gso_type & (SKB_GSO_TCPV4 | SKB_GSO_TCPV6)))
 			thlen += inner_tcp_hdrlen(skb);
+		else if (shinfo->gso_type & SKB_GSO_UDP_L4)
+			thlen += sizeof(struct udphdr);
 	} else if (likely(shinfo->gso_type & (SKB_GSO_TCPV4 | SKB_GSO_TCPV6))) {
 		thlen = tcp_hdrlen(skb);
 	} else if (unlikely(skb_is_gso_sctp(skb))) {
-- 
2.53.0

