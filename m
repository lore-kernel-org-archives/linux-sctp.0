Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795987425;
	b=FyWZS3zQ+b1o/nj4gJmzXonnq55ZtTswEnxYZMoNiwZnpnQAuaOWxuESlC2Luz7lRtmx
	 DQ4FiBOg66bo22N+71JrwTAf/8vUnv6pcAma3MMH4nKJMyBive7Grvm04y7sGyT23zJ4E
	 3hLrdbCnim5QhOnAR/HxUw6oEYMGITX4E5PfGz+/yNuBETzLPS8jjSsUA2tSKj1AG1+TJ
	 CHhsGpJ0ESiighhPHxoDUyqABxu1icQt3LWQmaGu0fxHg2MCYHVqyECol5cJuOjE+gChS
	 NeV9kqtwKTmjXvSqqeGlHgHMQsYS7rdRl/r29BNL6oM6igm2pKgYF+TfRkMtweP9zhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795987425;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=1+QqZh8NY0iGV0IVIBX0m5hVlavH0qU98b1amGiroZE=;
	b=TJ9hXbZFztX5FD7lN3zUU8n5M9YStPAELTM0DDZm2S/MahHQEhV7gLr9BzbMjeTlCJbr
	 G0O+DhJq6kNhmNAbuEFT8x/FwjgGWRQUCJ+EPYXI7wVSGCs349h58QVOAKSCMuXLaZcsE
	 HoIH5kB3LpE97Kr+7Ix6mgBtFsEWMqie6l9QEiCq9o/MuJLJpAiyDSpFrx55xJBTweKgg
	 oKQ4GupshkVQmLP4GkSOABGp5EGN+M/LcivMhSvN89U+VlPiMOx6bnzV5DufB+maiuAsb
	 yrjRT8uJSoMcpOTk9dnxbvO6uGh5Iqa9meVsDClzHo9MSbXmw6M+1KrZGA4DxlEp/PQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="rHagKk/R";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1FDE606A325
	for <linux-sctp@vger.kernel.org>; Sun, 29 Nov 2026 21:23:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1FDE606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=rHagKk/R
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b4ea3c5afaso65199937b3.1
        for <linux-sctp@vger.kernel.org>; Sun, 29 Nov 2026 13:23:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795987424; cv=none;
        d=google.com; s=arc-20260327;
        b=ptIVOei+6A1xDYLTAk1+xpAy2ZbkSQCG5lB8MfRQcrKYfWwvse79t8MKAJ8jB4ZejY
         vEzAASBmvpKst+KZt1IC9gaFe1OXnkheIXhpL+jKG9zFOLkdBSI3WFxhw5qfkDqnMJJH
         rybx1S0EojiqEb8cobRdRQQGcmtu13hcmweD9lueqQVrgmVxeNgVEB+3o3MIzWBIKtE8
         KCa7Hp3j6RFZzYcR7TiaphOg8d0ItTkxxuIqG262ASqxCoPgXrtnPih5qZWvR0Eyll4t
         fLsYM1YyR6dAoTILHiAtUICjJsv22lfnqS/wI4LCUn9L3H5Xvv8eFzQPxzvXShQtrGRy
         KOGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=1+QqZh8NY0iGV0IVIBX0m5hVlavH0qU98b1amGiroZE=;
        fh=/Tx7/lvmLsRYS+WzBYd51i/vRbyX/vEoUj5tQq4YOSY=;
        b=SF3QyROyPjWVb/f/5JJJDiyG4r576FRwe4gXfFUVASxtxS7AA5a+yDHqUaGanf+fLp
         RPE8ZLmxg1cPjKQMJxWK8UREDZ/zlmypKa8dyp0/VIFHADQe3wOwT+SG1aKb1J1IHcFZ
         pFJStwtOy3989MZT4r3s1gMg53DZLr5DL+wVjsh17oclIO1/ZZxSrx6Pmn7UuCtRRsKE
         FVav6/czXWBE+phV2PTpgR6F/NEuVZJE4mvGVBpYQMGtmGLDuvKbQrYvD7bVRzTgejHt
         X9dEYYF04aC+hSEkka1dRbDuPPZ1XCXT6F3c7MxHXc4OMuIPt0SglUYh88Ckham+8WFi
         xJ9A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795987424; x=1796592224; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1+QqZh8NY0iGV0IVIBX0m5hVlavH0qU98b1amGiroZE=;
        b=rHagKk/R/S3jF3fgWoTc/kxYLN4K9LG8eFWtQ4SS4tf7fs8BAsgKjU0tCjH3pArj3N
         vNV42Dv2Bb/E0kfByY648ShqOPjXAc4z7pIGldXEHP/T9tQ4CKt4BXcIFZSn4DstYqGK
         ou6BFO8R9sWZVqET8FH1AZY6IMShKsa2FsN1FbDCat8CwblmE/S47cOrHJ4go0Gddwb4
         u8xvLQnhuv44FL+qAUoeE7jd+uTMQu1htoO7DjC+JDG00Nr1JRwjxNIo5D7+84oRgZQo
         SqKhF2+PsbngZFS+M/QvfNut48cBQRfkvVRp4IBpAflD2eIHTLcWeD3wAgjw2XD0qsqb
         eBrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795987424; x=1796592224;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1+QqZh8NY0iGV0IVIBX0m5hVlavH0qU98b1amGiroZE=;
        b=aPG92Ts0WJFOj5CJftQT1FlHouhbJLBUhP9cVVe1jO/yqg4jFJlPCM/GrhpmtO7P3z
         Waq9UmSno29pZ/T9hxZXwMkkE+KTggIoJAVrIw+4unYJU2/hn8oD2LlllD2TPppJnGOc
         62tcSzrNrwILDv/WF6SErYEhdPngrI0A5Ktu8wgpqG3T8GCVHVeGCW9LUXH/8HepROp5
         81UgyRkVzDXsCR+V48QMmf/9y7I3Ax2Gq2jULXK1IXD3TEh7TqlMvHG0dDWAWmE9J+Bh
         BSaHZHkyOdiKUrAObUaMoRdPEFS/S52/OmDPc5y6IhRdEe70MPqE/kERD4HTAw7Njzyp
         AvwQ==
X-Forwarded-Encrypted: i=1; AL+hErFRXJrv6yTZ7EiLJQw5ny/28sWpKN5fLDhqE9XpV2ex3/KawsiSn6zCFXiqxVAavb5mXXaJ2DyK0S+A@vger.kernel.org
X-Gm-Message-State: APuU4Z9/yEHJB207lcsN+O7/GhnrMvYhY4Frg3TMs7/NQ0NJYlFwjQou
	HYmNgb8YPL7fXcsb9FE1doQKGSeXGtBNa5UcBxnpysxRhWGo880Ct6Y06hZNjenAH5VzrgKFq3w
	cwq78pwwLkCZWKtuLjoGg0NrnqNM/+jOLIowhtNsG
X-Gm-Gg: AZFdTZcBixH6Q4STv6SUHETJT6NHJGsAtbjCq6eLyjBQrUihfPC9Rg5ozuQmSBe16bt
	XtlyFydYINWgg4PWGHM/r7thOR3CXWVOVEte3ggtGyhut7OM62RdpL1qOdl5p9RSCGM8PFHWNfp
	8kJuqVqAFXOn5WnlsPSjRfoGl3REiFkH0lvr6M7L/F/3j0BrYRSaGAH6DIG5QqMgKRRNDoSV4Nl
	UQEvMtTd3UjMKKlyhIoodvzWuBWUcV7eqfthkX6uwWQBlz5CrFbVxobGvJiGMCmhg68bNHDPgQn
	P3pOUEdMo8dPtMv3pdx2T+aUrXRmeti/0F9MQryIx2ZpoFrRcfHlYQx/hsOgPVRX1YrrW1WYBO9
	44PZbYgAKB46ACKzOe9eZr80ewS/wkzflN83mxyszWZxY9mXI9lHtaAOWsXObrr0Ks3XvOzDVTD
	HtGdOpn8sKkaUIrF4C6kSre5BrUc/SB8lohHc1Is9e48ERvT4FIzsqXodCNMpJ3P6ToIS8+ryUs
	d7tvdHO0YYAiaGcLz7NP/bi1hwblqFwqYKvCw+zCFrK8xF0taehQsIygiVRcu0tYGPhK3Su/sHv
	n+U5jS2CHspJsFO4b+e1sbCL31iiVVU/OP+/7KvvUFed2iDLCjXWhJbJUxzCGTqk5Fu2kfWVWti
	GleGLuwiMwnFOMGMXb31jyMcIcHbi8f52LmBVvfr6mP83UUsELyXz
X-Received: by 2002:a05:690c:6509:b0:8b4:d91e:cb44 with SMTP id
 00721157ae682-8b5205182e6mr115641597b3.99.1795987423780; Sun, 29 Nov 2026
 13:23:43 -0800 (PST)
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1795884313.git.julius@bairaktaris.de> <awuOY-_d7MECkOTk@devvm16445.scu0.facebook.com>
 <20261129112925.1451886-1-julius@bairaktaris.de> <awxt7Y-N-qnXUfIS@devvm16445.scu0.facebook.com>
In-Reply-To: <awxt7Y-N-qnXUfIS@devvm16445.scu0.facebook.com>
From: Julius Bairaktaris <julius@bairaktaris.de>
Date: Sun, 29 Nov 2026 21:23:07 +0000
X-Gm-Features: Aa3M54pSHr28o9vz5_RoQKFF6Y8l0iALh-3sUayE3H2SiudTWbBTfb9wkxXVZo4
Message-ID: <CAC1t37+k09jb2mMvKcLvDhpB5AmUEJO7TYUuGOASdN-iyH=wZQ@mail.gmail.com>
Subject: Re: [PATCH net 0/3] net: gso: segment length of encapsulated GSO packets
To: Stanislav Fomichev <sdf.kernel@gmail.com>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, willemb@google.com, 
	willemdebruijn.kernel@gmail.com, ncardwell@google.com, kuniyu@google.com, 
	alice.kernel@fastmail.im, wang.zhan@smartx.com, marcelo.leitner@gmail.com, 
	lucien.xin@gmail.com, linux-sctp@vger.kernel.org, dsahern@kernel.org, 
	steffen.klassert@secunet.com, nbd@nbd.name
Content-Type: text/plain; charset="UTF-8"

No Problem! Thanks for all the reviews!
