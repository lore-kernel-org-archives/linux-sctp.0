Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268142;
	b=4uLFIGVRqcBV7IgX4bC1I4mT8bd3Pimkc0TPhISVOp4rkN0moYi9IpN+AdRHBhwzlg09
	 fDmO5KkTspznifZ+hxi+83KBk8QCd57rkfaJE5eI2AMyATQZ9cLNYVbG4xhZrxEJa/D5p
	 /5G86bz8FzsEFlV7nNkmTT7UZwHbYiOdrfAoONy4zMGizLhiybrSUMKy3EfQgBNNTkiPx
	 4efrdy0g2Pho0wAFB2ECYs+P3Usq/bf2SdU3PvhAVONvfkrFNeTXxkGB70+CYtzPws23k
	 c8Nds3PoE1lBATzD7LUi0kaGUffk4OoEOxLWsriJXvBUHeIHMJqSwrk/FCjXhcnlWqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268142;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wTG2tCZLepuHHAMZaolSgavGMWeH1+LbTnvwUbp5sc4=;
	b=wtTLh2yQjtPrO+TEznK3Mliz6e3ZVrB0jxrHuS/uDVwwHjlv/vsxv/ReExw53/y6kFRo
	 cHL894n7KLFIGevNtLdK5rZ84AXdMswn2bEcyHfxVm9LslQPafTtJZkeB/VSsdB5JPdmY
	 s7pRtGrg8P7c0pxkteweJMFxH8uBs8ip7GHZKxz2QJris4Dmax7r+k/kUey4W9b5zAhB0
	 Wo5QYg/JbcdEeZzNrmjx7M8VORDR4KrEeXPg38l4twL50Y9wetNDL9bZuEgmJPyVhOEUN
	 jek9Bt9MRsDONSpE6AeK5LaI7jtuXDVZb54EYdOUz34kFog1qKaF02E87lTWPa05/Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cellusys.com;
	spf=pass smtp.mailfrom=cellusys.com;
	dkim=pass header.d=cellusys.com header.i=@cellusys.com header.a=rsa-sha256 header.s=google header.b=X5Z4ICIg;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECAEC606A329
	for <linux-sctp@vger.kernel.org>; Mon, 14 Dec 2026 17:09:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECAEC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cellusys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cellusys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cellusys.com header.i=@cellusys.com header.a=rsa-sha256 header.s=google header.b=X5Z4ICIg
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso19654375e9.3
        for <linux-sctp@vger.kernel.org>; Mon, 14 Dec 2026 09:09:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cellusys.com; s=google; t=1797268140; x=1797872940; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wTG2tCZLepuHHAMZaolSgavGMWeH1+LbTnvwUbp5sc4=;
        b=X5Z4ICIgdvbfqNsBNbZ2i3/4GnxjXnudhqSCp0+tIag6ZW8ja5eK0+diYHUhOtpfY5
         FbcPhgNsxf8cEUyMONsEwyxhbooeXRKi4FuviKMFhrba9C2oKBOgH1+0uNTSsRE7oPdA
         g/z6Ziak//uncRsIJE1i3MepzZsCcZupoMvUgudi4dSgqmHoUVzY6XOD5u+vKTkNKvU7
         kF8ea9Bv12op2Uy2mOEyaLqrIKBjPzzcs8a8g8oCVBIr6LHWxufUi+XanX0jiN+4BkpU
         0Dxn58RzK5u0ghrs5GqcmEqPsHb4WE8wZmxn/DUaKfm/whPIcSKQClPWEK6xTP/SKe5y
         eCaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797268140; x=1797872940;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wTG2tCZLepuHHAMZaolSgavGMWeH1+LbTnvwUbp5sc4=;
        b=jYB1UffEb4APi+Yh9WsqRziDl4L8/AklBUk6C6ZqQgPUZRx/ciR+RMq26Am118UP/W
         SpEj28Cpl+HseLKo7Hqog0Ygfveq4pdzChPPRLUv83HOlkhJIz5RWTE/b4o8QxJMHPUE
         x8wvV6x+iVpa8CR56Dx/WglGzdQaKnQD3PPOGlSr8dLahti9Q+5a5TD8ukp3Irrx/Y2X
         fSyvQKBpbJntFtElPpeCV7HF7qBGxF5kU7nBQ2rYAasvzZBaGhDI1vwkaHB5/2YbBVkG
         H24+/TABRwFHJRix/IS0h7bigXxhAgCnsSWvqAAfTVGqZ+rYJHSPPXQlZv5w3qDIRN1F
         /mrg==
X-Forwarded-Encrypted: i=1; AL+hErH+zs3MBVYcWeFCU39vVIQDhJkT9Z8QhbU3ebtdiTV0C43FhPp02eM1dK1u6Iy1hzMY7beoW2QSHVs5@vger.kernel.org
X-Gm-Message-State: APuU4Z+en27pFEomyKqitmMMVVZzRqFTsRVV3BVVTgRgL8N64M5wcwPq
	2FtUwySj110bSIxqRo2CTmdEHHizvBa306wbum1eV93vQ5uq/nLfMuTTu9aEUWG0RGg=
X-Gm-Gg: AZFdTZczhPqf19beNGwhAioRzXMKxOQ3iwsKLpRqokdD6d4HIiKi0w8gTEd50emi2q+
	VSv8cPQg6C1938POceBY8jPReSnHa1r6FJPHwyef/CCuiZKIarla88YUdgV7WW/5Jtu8BRZh9wU
	SlmMGD9dakvPG4+epO5Zj/CitXpY+pjXDyYfpF/kwUUZ2Za7DphtPY81vaYbfSW2RL/wqFPPUKb
	M3JmGfkcMUDhZ5bt9+SV+5YmR4m474JoYW3KbZUX3viXjA+Qkp2uydZjOolbbvHksBViuPYW038
	6Q4xedXUG+2IYLHJciUSydm9mgxRjT1xXEGz32aoS/jN6vy1Pi8fHEyof8rqS5bxEQ/AWKhP7Dr
	NliUkRE1EIJRRuUKJht1FqShNjU24bBDefF8aimawSiCa+99DaoLqgmVojhaKFBJ49d8g8uIkLv
	+0jaRAqXZAvGVNTAs133xi0uRHlIMqY20h8JlX9VwfCJ6q6I7aVDLj3hykrwwDkIKfpP2iFugQ9
	vEPl0GQYARvFA1poUZ9sBJYom6tSadeejsp+IbY1/QOwwQQJphdvkYEp7IpUGcThckDwjf++yYx
	YbE9gIZVQDTydDU02kt5lVeEVw6L/6zdntCH5FUgfMAkZzA02nQPMoldn68aMBGXu/zrZYoRz83
	Kjy8M6aoEcZ4=
X-Received: by 2002:a05:600c:34c8:b0:4bc:2bfe:978c with SMTP id 5b1f17b1804b1-4bc34d87addmr130331285e9.26.1797268140587;
        Mon, 14 Dec 2026 09:09:00 -0800 (PST)
Received: from dscRocky-build.localdomain (ip-83-147-170-154.wfd.metro.digiweb.ie. [83.147.170.154])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28ae66fcsm179442485e9.3.2026.12.14.09.08.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:09:00 -0800 (PST)
From: Warren Briggs <wbriggs@cellusys.com>
To: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Xin Long <lucien.xin@gmail.com>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	linux-sctp@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	netdev-bot+sashiko@kernel.org
Subject: Re: [PATCH net v5 2/2] sctp: drop a pending stream reconf request on peer restart
Date: Mon, 14 Dec 2026 12:08:14 -0500
Message-ID: <20261214170814.1653-1-wbriggs@cellusys.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <179719337181.3136.17691656860070138149@kernel.org>
References: <20261209191707.3301-1-wbriggs@cellusys.com> <20261209191707.3301-3-wbriggs@cellusys.com> <179719337181.3136.17691656860070138149@kernel.org>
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

I'm withdrawing this patch.

The review is right, and the commit message claimed more than the
patch does. On the sctp_sf_do_dupcook_b() path nothing purges the
outqueue, so a request that was never transmitted stays on the
control chunk list after the purge. It can still go out later with
its old request sequence number, after the user has been told it
failed and outcnt has been rolled back. The add-streams rollback also
uncounts sent_cnt_removable using the restarted peer's prsctp_capable
instead of the old one, and it can reach the stale stream->out_curr
that the failure path of sctp_process_strreset_resp() already leaves
behind. Fixing those properly needs changes in
sctp_stream_outq_migrate() and sctp_stream_alloc_out() that go beyond
what I set out to fix, so I'm not going to pursue it.

The problem the patch tried to fix is still there, for whoever wants
to look at it. If the peer restarts while one of our stream
reconfiguration requests is waiting for its answer,
sctp_assoc_update() keeps asoc->strreset_chunk and its reconf timer.
The restarted peer has no record of the request, so unless it was the
first request on the association the retransmission is answered with
"Error - Bad Sequence Number", and every later stream reset,
association reset or add-streams request on the association fails the
same way.

v6 will be patch 1 only, "sctp: carry peer capabilities across an
INIT collision", which is the issue I started with. I'll handle the
review comments on it there.

pw-bot: cr

Warren
