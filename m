Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796361042;
	b=AFhMkLQ9Zg/YCvZhnTFWyx4s8rwdDyjOXWFkdhJR2GUFW8WjzGayuRUpg0GyDke52shO
	 a4NxagpoCMhJcYsRkHYNDOfA2BvO1RT8llBMjt1rCKXwjlyHR38IhBypbmVT356o+9Hvr
	 028bEbAqnKK+0zFLLXCd/jhhm6yliDHhTQgk4FPZhoNBMzcvXv0nOJp0088bXvVqfogy0
	 5s5EYvNJjvoqwBlhk6GqJEXUQRV1Zfxc+SKzbTJOqnAGoUc3iztneRLL5KESlWdc5vAND
	 CLVYhoo/2d3b8pOVl95ffDJZ54FZb4xEj++/eSpfw7v9vru92M6JFxgCkEhGXy3KslA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796361042;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mo2mP7ce3oIN0X01c91e8ich+CjSm6O+7zDmc76l+s8=;
	b=J9STX+ezzEO/nQiM+u4aUk9Nl+stFrZPAalbKSup/2+AVP+UuRqmk2rWAmhPj+UWo7Af
	 DYfXpyjAZ88WuSUaNYosZ2qpTjpu8c3q51OmSV+Ztu3313e+80XcR8E1JpLaN8hj0MV7x
	 WviOdlRFbLaAagqmE6mjqw9PgvYcLUMm9KUQONVY7jksH/gCldLovFgaFDWsiwEgYMlrR
	 N7lcI5Nh0itSmVfGTj3Jv4bAfEEypK8k4JpURYxpuXIfwzo8saMad0jAxZRUSM2ApgczG
	 06fc/749ry0i+3TyY4Op6rfdEThhAwFd3jZ5ZxYWlPuSFO2mXVeAsYEEDmIeUfoyYgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=xM3eVfbu;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=dhAdY8MY;
	arc=none smtp.remote-ip=125.209.209.51
Received: from cvsmtppost102.wmail.worksmobile.com (cvsmtppost102.wmail.worksmobile.com [125.209.209.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91427606A322
	for <linux-sctp@vger.kernel.org>; Fri,  4 Dec 2026 05:10:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91427606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=xM3eVfbu;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=dhAdY8MY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796361038;
	bh=mdRwsvn+LfNeywwaRkxhacpAoAsrRfCjgInYG2me8HE=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=xM3eVfbu7RQ9WJR8eKF6lyeOfeMxYpbeg5sZhoNliru6USzKD05uRE8qnzMxbCov3
	 Y3UH/opDAFmy8os8ZrmpTQ91VuQNoOYW/dssadQp7JKPrXIxGRJSo1rpzMr9Fg6XKo
	 Yba+639Ndazcok+Ho+gWOe91w2rUDgup9Ahjj0C96/iKQwPSXc4tY4odUneH7f7byQ
	 byssXpih2MtyavtY3w8jSFJQkdRYkhquAqv1qlgU5wlg72/V2eUz9Wp3ykul4NwdHu
	 TE5dI8rJ4lbg8BGc8k+kHoxAbWjtPL6bP6SyomQEkoreT8ZSkaGEHJs39viZbyuTqb
	 7mIiA6zc9fxjg==
Received: from kr1-hmac-real-4 ([10.174.201.129])
  by cvsmtppost102.wmail.worksmobile.com with ESMTP id Qki+kRSkQZuJl+m+RnQI+Q
  for <linux-sctp@vger.kernel.org>;
  Fri, 04 Dec 2026 05:10:38 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796361038; bh=mdRwsvn+LfNeywwaRkxhacpAoAsrRfCjgInYG2me8HE=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=dhAdY8MY8Nf3aZZYAR9GHG4jvVU7uJ0fXwLcsCvm8dwlKxMToCde1Op3jtdrS1s4v
	 7caW/V6rsGXZOATieAYiwf/qylb4WClqaHgfb91HMhKD+yqG5zkCDy1X6REwwyPYKX
	 wsWXCXdpOPn2Z8F00H2u/AsaAhV5sfdCwhIX+0+/tpbOqv3VyNMDhNCPi9Ue+2t5M5
	 W9cFiTp574Mi78ZL3jQhFkPcc6sG+aJe3+ADLM4p2LuL8Dw16EuUFQudNnlLYAsFpp
	 43FtAg2rRR/ocjHef5K/0p1pF7xzsGq24N4NBDSHEYB/8fcj7Q2Cy0/Xb1f9Hj3wco
	 MiJo1ISWy1EaA==
X-Session-ID: dNIfobbJRLqmt3FSNoCioA
X-Works-Send-Opt: wqYXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAuwjAuraAvqKAU/FokYjHmm
X-Works-Smtp-Source: Y9KZKqMlFqJZ+HmXKqM/+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id dNIfobbJRLqmt3FSNoCioA
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Fri, 04 Dec 2026 05:10:37 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Xin Long <lucien.xin@gmail.com>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Michio Honda <micchie@sfc.wide.ad.jp>,
	linux-sctp@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH net] sctp: use GFP_ATOMIC for ASCONF primitives
Date: Fri,  4 Dec 2026 14:10:37 +0900
Message-ID: <179634185399.673697.10672277502364413487@skku.edu>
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

The auto-ASCONF address work queue invokes sctp_primitive_ASCONF() from its
timer while holding the address work queue and socket spinlocks.  The
generated primitive wrapper passes GFP_KERNEL to sctp_do_sm(), so transmit
allocation can enter reclaim from softirq context:

  BUG: sleeping function called from invalid context at
    include/linux/sched/mm.h:322
  Call Trace:
   <IRQ>
   __alloc_skb (net/core/skbuff.c:705)
   sctp_packet_transmit (net/sctp/output.c:604)
   sctp_outq_flush (net/sctp/outqueue.c:1177 net/sctp/outqueue.c:1225)
   sctp_do_sm (net/sctp/sm_sideeffect.c:1826 net/sctp/sm_sideeffect.c:1211)
   sctp_primitive_ASCONF (net/sctp/primitive.c:198)
   sctp_send_asconf_add_ip (net/sctp/socket.c:695)
   sctp_addr_wq_timeout_handler (net/sctp/protocol.c:648)

Use GFP_ATOMIC for the ASCONF primitive.  Keep GFP_KERNEL for the other
primitive wrappers, which are not called by this timer path.

Fixes: 9f7d653b67ae ("sctp: Add Auto-ASCONF support (core).")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
This issue was found by an LLM-guided test generator used in our research prototype.
A reproducer is available on request.

 net/sctp/primitive.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/sctp/primitive.c b/net/sctp/primitive.c
index 782d673c3fba..fb35db712202 100644
--- a/net/sctp/primitive.c
+++ b/net/sctp/primitive.c
@@ -48,7 +48,8 @@ int sctp_primitive_ ## name(struct net *net, struct sctp_association *asoc, \
 	ep = asoc ? asoc->ep : NULL; \
 	\
 	error = sctp_do_sm(net, event_type, subtype, state, ep, asoc,	\
-			   arg, GFP_KERNEL); \
+			   arg, SCTP_PRIMITIVE_ ## name == SCTP_PRIMITIVE_ASCONF ? \
+			   GFP_ATOMIC : GFP_KERNEL); \
 	return error; \
 }
 
-- 
2.43.0

